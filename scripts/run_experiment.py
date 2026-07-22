import os
import re
import json
import glob
import shutil
import subprocess
from openai import OpenAI

# ==============================================================================
# SECTION 1: ENVIRONMENT & DATABASE SETUP
# ==============================================================================

def setup_dev_environment():
    """Installs JDK 8, Maven, and MySQL server, then configures environment paths."""
    print("--- Setting up JDK 8, Maven, and MySQL Server ---")
    
    commands = [
        "sudo apt-get update -qq",
        "sudo apt-get install -y openjdk-8-jdk maven mysql-server -qq",
        "sudo update-alternatives --set java /usr/lib/jvm/java-8-openjdk-amd64/jre/bin/java",
        "sudo update-alternatives --set javac /usr/lib/jvm/java-8-openjdk-amd64/bin/javac",
        "sudo service mysql start"
    ]
    
    for cmd in commands:
        subprocess.run(cmd, shell=True, check=True)
        
    os.environ['JAVA_HOME'] = '/usr/lib/jvm/java-8-openjdk-amd64'
    os.environ['M2_HOME'] = '/usr/share/maven'
    os.environ['PATH'] += f":{os.environ['JAVA_HOME']}/bin:{os.environ['M2_HOME']}/bin"
    print("Environment setup completed successfully.\n")

def setup_database(schema_sql_path):
    """Initializes the MySQL database and injects the schema and initial data."""
    print("--- Initializing MySQL Database ---")
    db_commands = [
        'mysql -u root -e "ALTER USER \'root\'@\'localhost\' IDENTIFIED WITH mysql_native_password BY \'123456\'; FLUSH PRIVILEGES;"',
        'mysql -u root -p123456 -e "CREATE DATABASE IF NOT EXISTS shopping_cart;"',
        f'mysql -u root -p123456 shopping_cart < {schema_sql_path}'
    ]
    
    for cmd in db_commands:
        subprocess.run(cmd, shell=True, check=True)
    print("Database setup and schema injection completed.\n")


# ==============================================================================
# SECTION 2: CONFIGURATION & OPENAI CLIENT INITIALIZATION
# ==============================================================================

BASE_DIR = "/content/drive/MyDrive/SWT-SU26-SE1905-Group01-ExperimentOutput"
TARGET_PROJECT_PATH = os.path.join(BASE_DIR, "Target-Project")
SRS_DOCS_PATH = os.path.join(BASE_DIR, "SRS-Docs")
BATCHES_DIR = os.path.join(BASE_DIR, "Batches")
REPORTS_DIR = os.path.join(BASE_DIR, "Reports")
PITEST_DIR = os.path.join(BASE_DIR, "Pitest")

# Ensure required output directories exist
for folder in [BATCHES_DIR, REPORTS_DIR, PITEST_DIR]:
    os.makedirs(folder, exist_ok=True)

# Initialize OpenAI Client (Ensure OPENAI_API_KEY is set in environment)
client = OpenAI(api_key=os.getenv("OPENAI_API_KEY", "YOUR_OPENAI_API_KEY"))


# ==============================================================================
# SECTION 3: CONTEXT LOADING & PROMPT GENERATION ENGINE
# ==============================================================================

def load_context_files():
    """Loads system specs, domain vocabulary, and database schema into memory."""
    with open(os.path.join(SRS_DOCS_PATH, "SystemSpecification.md"), "r") as f:
        sys_spec = f.read()
    with open(os.path.join(SRS_DOCS_PATH, "FeatureVocabulary.txt"), "r") as f:
        vocab = f.read()
    with open(os.path.join(SRS_DOCS_PATH, "TableSchema.txt"), "r") as f:
        schema = f.read()
    with open(os.path.join(SRS_DOCS_PATH, "modular_dataset_100_us.json"), "r") as f:
        user_stories = json.load(f)
    return sys_spec, vocab, schema, user_stories

def build_prompt(user_story, strategy, sys_spec, vocab, schema):
    """Constructs prompt based on the experimental strategy: Zero-shot, Few-shot, or CoT."""
    
    base_instructions = f"""
You are an expert BDD automation engineer. Generate a valid Cucumber Gherkin .feature file for the following User Story.
Strictly adhere to the domain vocabulary and schema provided below. Do NOT hallucinate step definitions or table column names.

SYSTEM SPECIFICATION:
{sys_spec}

FEATURE VOCABULARY:
{vocab}

DATABASE SCHEMA:
{schema}

TARGET USER STORY:
{json.dumps(user_story, indent=2)}
"""

    if strategy == "Zero-shot":
        prompt = base_instructions + "\nOutput ONLY valid Gherkin feature file syntax without markdown formatting or commentary."
        
    elif strategy == "Few-shot":
        few_shot_example = """
EXAMPLE:
Feature: User Login
  Scenario: Successful login with valid credentials
    Given the user is on the login page
    When the user enters valid credentials
    Then the user should be redirected to the dashboard
"""
        prompt = base_instructions + f"\n{few_shot_example}\nOutput ONLY valid Gherkin feature file syntax."
        
    elif strategy == "Cot":
        prompt = base_instructions + """
Think step-by-step before generating the feature file:
1. Identify the core entity and action in the User Story.
2. Map actions to exact vocabulary in FeatureVocabulary.txt.
3. Validate database constraints against TableSchema.txt.
4. Construct Scenario and Scenario Outline blocks.

Provide your reasoning inside <thought> tags, followed by the final executable .feature file.
"""
    return prompt

def generate_gherkin_feature(user_story, strategy, sys_spec, vocab, schema):
    """Calls OpenAI API to produce Gherkin feature scripts."""
    prompt = build_prompt(user_story, strategy, sys_spec, vocab, schema)
    
    response = client.chat.completions.create(
        model="gpt-4o-mini",
        messages=[{"role": "user", "content": prompt}],
        temperature=0
    )
    
    content = response.choices[0].message.content
    
    # Extract Gherkin content if CoT reasoning or markdown blocks are present
    if "```gherkin" in content:
        content = re.search(r"```gherkin\n(.*?)```", content, re.DOTALL).group(1)
    elif "```" in content:
        content = re.search(r"```\n(.*?)```", content, re.DOTALL).group(1)
        
    return content.strip()


# ==============================================================================
# SECTION 4: EXECUTION HARNESS & SELF-HEALING QUARANTINE MECHANISM
# ==============================================================================

def execute_maven_command(project_path, goal="test"):
    """Executes Maven commands (e.g., test execution or PITest mutation analysis)."""
    env = os.environ.copy()
    cmd = f"mvn {goal}"
    
    result = subprocess.run(
        cmd,
        cwd=project_path,
        shell=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        env=env
    )
    return result.returncode, result.stdout, result.stderr

def quarantine_failing_tests(features_dir, test_log_output):
    """
    PASS 1 FILTER / SELF-HEALING MECHANISM:
    Parses test logs to find failing scenario names and injects @ignore tags
    into the corresponding .feature files to disable them.
    """
    failed_scenarios = set(re.findall(r"Scenario:\s*(.*?)\s*#", test_log_output))
    if not failed_scenarios:
        print("No failing scenarios detected for quarantine.")
        return 0

    quarantined_count = 0
    feature_files = glob.glob(os.path.join(features_dir, "*.feature"))
    
    for file_path in feature_files:
        with open(file_path, "r") as f:
            lines = f.readlines()
            
        modified = False
        new_lines = []
        for line in lines:
            # Check if line defines a scenario that failed
            match = re.match(r"^\s*Scenario:\s*(.*)", line)
            if match and match.group(1).strip() in failed_scenarios:
                new_lines.append("  @ignore\n")
                modified = True
                quarantined_count += 1
            new_lines.append(line)
            
        if modified:
            with open(file_path, "w") as f:
                f.writelines(new_lines)
                
    print(f"Quarantined {quarantined_count} failing scenario(s) with @ignore tags.")
    return quarantined_count


# ==============================================================================
# SECTION 5: INTEGRATED EXPERIMENT PIPELINE & MASTER ORCHESTRATOR
# ==============================================================================

def run_integrated_experiment_pipeline(strategy, batch_name):
    """
    Executes the 2-Pass Self-Healing Pipeline for a single Batch and Strategy:
    1. Generates BDD Feature Files.
    2. Pass 1: Executes tests and injects @ignore tags into broken scenarios.
    3. Pass 2: Re-runs stable test suite and triggers PITest Mutation Testing.
    """
    print(f"\n{'='*70}\n[START] PIPELINE: {batch_name} | Strategy: {strategy}\n{'='*70}")
    
    sys_spec, vocab, schema, user_stories = load_context_files()
    batch_output_dir = os.path.join(BATCHES_DIR, batch_name, strategy)
    os.makedirs(batch_output_dir, exist_ok=True)
    
    # Target path inside Java test resources
    target_feature_dir = os.path.join(TARGET_PROJECT_PATH, "src/test/resources/features")
    if os.path.exists(target_feature_dir):
        shutil.rmtree(target_feature_dir)
    os.makedirs(target_feature_dir, exist_ok=True)

    # --------------------------------------------------------------------------
    # STEP 1: GENERATE GHERKIN FEATURE FILES
    # --------------------------------------------------------------------------
    print("--> Generating Gherkin Feature Files...")
    for us in user_stories:
        feature_code = generate_gherkin_feature(us, strategy, sys_spec, vocab, schema)
        us_id = us.get("id", f"US-{user_stories.index(us):03d}")
        
        # Save to batch archive and target project test directory
        for dest in [batch_output_dir, target_feature_dir]:
            with open(os.path.join(dest, f"{us_id}.feature"), "w") as f:
                f.write(feature_code)

    # --------------------------------------------------------------------------
    # STEP 2: PASS 1 - EXECUTE & SELF-HEAL (QUARANTINE)
    # --------------------------------------------------------------------------
    print("--> [Pass 1] Running initial test execution...")
    return_code, stdout, stderr = execute_maven_command(TARGET_PROJECT_PATH, goal="test")
    
    # Quarantine broken scenarios directly in target feature folder
    quarantine_failing_tests(target_feature_dir, stdout)

    # Sync quarantine tags back to Batch output directory
    for f in glob.glob(os.path.join(target_feature_dir, "*.feature")):
        shutil.copy(f, batch_output_dir)

    # --------------------------------------------------------------------------
    # STEP 3: PASS 2 - MUTATION COVERAGE (PITEST)
    # --------------------------------------------------------------------------
    print("--> [Pass 2] Executing PITest Mutation Coverage on quarantined suite...")
    pit_code, pit_stdout, _ = execute_maven_command(TARGET_PROJECT_PATH, goal="pitest:mutationCoverage")
    
    # Save Mutation Report XML
    pit_report_src = os.path.join(TARGET_PROJECT_PATH, "target/pit-reports/mutations.xml")
    if os.path.exists(pit_report_src):
        dest_report = os.path.join(PITEST_DIR, f"mutation-{strategy}-{batch_name}.xml")
        shutil.copy(pit_report_src, dest_report)
        print(f"Saved mutation report to: {dest_report}")

    print(f"[FINISHED] PIPELINE: {batch_name} | Strategy: {strategy}\n{'='*70}\n")


def run_full_experiment_suite():
    """
    Master orchestrator looping through all experimental batches and prompt strategies.
    Runs 9 Batches across 3 Prompting Strategies (27 total experiment runs).
    """
    batches = [f"Batch{i:02d}" for i in range(1, 10)]
    strategies = ['Zero-shot', 'Few-shot', 'Cot']
    
    for batch in batches:
        for strategy in strategies:
            try:
                run_integrated_experiment_pipeline(strategy, batch)
            except Exception as e:
                print(f"[ERROR] Failed execution for {batch} | {strategy}: {str(e)}")
                continue

# ==============================================================================
# MAIN ENTRY POINT
# ==============================================================================

if __name__ == "__main__":
    # Setup environment and database
    setup_dev_environment()
    setup_database(os.path.join(SRS_DOCS_PATH, "TableSchema.txt"))
    
    # Execute full research experiment
    run_full_experiment_suite()