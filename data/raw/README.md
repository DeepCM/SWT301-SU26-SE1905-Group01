# SWT301 Research-Based Learning (SU26) — Group 01

> **Project Title:** Empirical Evaluation and Automated Test Generation for Web-Based E-Commerce Systems
> **Course Code:** SWT301 — Software Testing
> **Semester:** Summer 2026 (SU26)
> **Class:** SE1905
> **Group:** Group 01

---

## Project Overview

This repository contains the complete experimental framework, ground-truth dataset, automation scripts, and evaluation results for our research project under **SWT301**. The study evaluates automated test generation, SRS-to-test mapping, and LLM-driven BDD test script synthesis on a real-world System Under Test (SUT).

* **Target System Under Test (SUT):** [Shopping Cart Web Application](https://github.com/shashirajraja/shopping-cart.git)
* **SUT Stack:** Java 8, Maven, Spring MVC, MySQL, Cucumber BDD, PITest

---

## Repository Directory Structure

```text
SWT301-SU26-SE1905-Group01[FINAL]/
├── data/
│   ├── raw/                                # Raw, unprocessed datasets and logs
│   ├── Ground-Truth/                    # Curated baseline dataset for evaluation
│   │   ├── dataset/                        # User Story (US) JSON datasets
│   │   │   ├── master_dataset_100_us.json         # Full 100 User Stories master set
│   │   │   ├── modular_dataset_100_us.json        # Module-segmented user stories
│   │   │   ├── pilot_dataset_100_us.json          # Active pilot benchmarking dataset
│   │   │   └── archivedPilot01_dataset_100_us.json# Initial pilot benchmark archive
│   │   ├── srs-docs/                        # Software Requirements Specifications
│   │   │   ├── SystemSummary.md               # High-level architecture summary
│   │   │   ├── SystemSpecification.md         # Detailed functional specifications
│   │   │   └── SystemModule.md                # System module definitions
│   │   ├── helper/                          # Context and vocabulary mappings
│   │   │   ├── ModuleMapping.md               # Module-to-feature mapping
│   │   │   ├── FeatureVocabulary.txt          # Standard domain vocabulary
│   │   │   ├── UiMapping.txt                  # UI selector and DOM component map
│   │   │   └── TableSchema.txt                # Database schema reference
│   │   └── code/                            # Ground truth source code references
│   │       ├── ConsolidatedBackendSourceReference.md
│   │       └── StepDefinitions.java          # Baseline BDD step implementations
│   └── Target-Project/                      # Cloned SUT repo (shopping-cart)
├── scripts/                                # Automation and evaluation scripts
│   ├── test_api.py                         # API connectivity and endpoint verifier
│   ├── run_experiment.py                    # Main experiment execution runner
│   ├── history_experiment.py                # History of experimenting
│   └── compute_metric.py                    # Quantitative metrics computation
├── results/                                # Outputs and evaluation metrics
│   ├── rq1_execution_metrics.csv            # RQ1: Generation time, passing rates, coverage
│   ├── rq2_failure_taxonomy.csv             # RQ2: Categorized failure root causes
│   ├── full_api_log.csv                     # Detailed API request/response logs
│   ├── Full-run/                            # Results from full experiment execution
│   ├── Pilot/                               # Results from active pilot run
│   ├── Archived-Pilot/                      # First archived pilot run
│   └── Archived-Pilot-02/                   # Second archived pilot run
├── figures/                                # Visualization outputs for research paper
│   ├── fig1_distribution.png                # Failure distribution chart
│   └── fig2_comparison.png                 # Strategy performance comparison
├── team-synthesis/                         # Merged team reports, drafts, and syntheses
├── member-Nguyen_Hoang_Gia_Thanh/           # Individual workspace
├── member-Le_Thanh_Hoang/                  # Individual workspace
├── member-Nguyen_Viet_Hy_bach/             # Individual workspace
└── member-Tran_Hoang_Thai/                 # Individual workspace

```

---

## Research Questions & Deliverables

* **RQ1 (Executable Rate & Pass Metrics):** Evaluates the syntax validity, compilation success, and execution pass rates of LLM-generated BDD feature files (`results/rq1_execution_metrics.csv`).
* **RQ2 (Failure Taxonomy):** Categorizes execution failures into semantic, syntactic, context-mismatch, and missing step definition errors (`results/rq2_failure_taxonomy.csv`).
* **Figures & Visualizations:** High-resolution plots summarizing execution rates and failure taxonomy distributions (`figures/`).

---

## 🛠️ Getting Started & Reproduction Guide

### 1. Prerequisites

Before running the experiment pipeline, ensure your system has the following installed:

* **Python:** 3.9 or higher
* **Java Development Kit (JDK):** Java 8 (required by `Target-Project`)
* **Build Tool:** Apache Maven 3.6+
* **Database:** MySQL 8.0+ (required if running full end-to-end target integration)

Install the required Python dependencies:

```bash
pip install pandas numpy matplotlib requests tqdm python-dotenv

```

---

### 2. Mandatory Configuration (API Keys & Path Alignment)

> **CRITICAL REQUIRED STEP BEFORE EXECUTION**
> The Python scripts inside `scripts/` contain hardcoded directory paths and placeholder API credentials. You **must** reconfigure these paths and insert your LLM API credentials before running any script.

#### A. Configure API Credentials

Open `scripts/test_api.py` and `scripts/run_experiment.py`, then insert your LLM API key or set up an environment variable:

```python
# In scripts/test_api.py and scripts/run_experiment.py
API_KEY = "YOUR_ACTUAL_API_KEY_HERE"  # Replace placeholder with your LLM API Key

```

#### B. Reconfigure Base Folder Paths

Locate the path variables at the top of the scripts (`scripts/run_experiment.py`, `scripts/compute_metric.py`, and `scripts/history_experiment.py`) and update them to match your local repository directory structure:

```python
# Example path adjustment inside script files:
BASE_DIR = "/path/to/your/local/SWT301-SU26-SE1905-Group01[FINAL]"
PROJECT_PATH = os.path.join(BASE_DIR, "data/Target-Project")
RESULTS_DIR = os.path.join(BASE_DIR, "results")

```

---

### 3. Verify API Connectivity

Run the API diagnostic script to verify that your endpoint and credentials are fully functional:

```bash
python scripts/test_api.py

```

Expected output: `✓ API Connection Successful [Status 200]`

---

### 4. Execute the Experiment Pipeline

To execute test script generation and automated execution against the 100 User Stories dataset (`data/Ground-Truth/dataset/master_dataset_100_us.json`):

```bash
python scripts/run_experiment.py

```

This script will:

1. Inject generated `.feature` files into `data/Target-Project/src/test/resources/features`.
2. Run the Pass 1 Cucumber test suite to capture initial failures.
3. Apply quarantine `@ignore` tags to non-compiling scenarios.
4. Run Pass 2 verification and write execution logs to `results/`.

---

### 5. Compute Metrics & Generate Figures

After the experiment run completes, process the generated logs to extract RQ1 and RQ2 metrics and generate high-resolution figures for report generation:

```bash
python scripts/compute_metric.py

```

Outputs generated:

* `results/rq1_execution_metrics.csv`
* `results/rq2_failure_taxonomy.csv`
* `figures/fig1_distribution.png` (300 DPI)
* `figures/fig2_comparison.png` (300 DPI)

---

## License & Acknowledgments

This research is conducted as part of the **SWT301 (Software Testing)** course at FPT University. The target application used for empirical evaluation is the open-source [Shopping Cart](https://github.com/shashirajraja/shopping-cart.git) project by Shashiraj Raja.