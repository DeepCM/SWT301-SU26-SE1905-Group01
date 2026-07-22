import os
import re
import glob
import pandas as pd
from collections import defaultdict

def analyze_experiment_logs():
    base_output_dir = '/content/drive/MyDrive/SWT-SU26-SE1905-Group01-ExperimentOutput'
    results_cucumber_dir = os.path.join(base_output_dir, 'Results/Cucumber')
    reports_dir = os.path.join(base_output_dir, 'Reports')
    os.makedirs(reports_dir, exist_ok=True)

    rq1_rows = []
    rq2_failure_counts = defaultdict(lambda: defaultdict(int))

    failure_patterns = {
        'StepDefinitionNotFound': [r'UndefinedStepException', r'NoStepDefinitionException', r'is undefined', r'implement this step'],
        'AssertionError': [r'java\.lang\.AssertionError', r'Assertion failed', r'ComparisonFailure'],
        'NullPointerException': [r'java\.lang\.NullPointerException'],
        'Compilation/Syntax Error': [r'compilation failure', r'cannot find symbol', r'package .* does not exist', r'IllegalArgumentException'],
        'Database Error': [r'java\.sql\.', r'SQLException', r'Communications link failure']
    }

    batches = [f'Batch{i:02d}' for i in range(1, 10)]
    strategies = ['Zero-shot', 'Few-shot', 'Cot']

    for batch in batches:
        for strategy in strategies:
            log_file_path = os.path.join(results_cucumber_dir, batch, strategy, f'test_log_{strategy}.txt')
            failure_file_path = os.path.join(results_cucumber_dir, batch, strategy, f'test_failures_{strategy}.txt')

            if os.path.exists(log_file_path):
                with open(log_file_path, 'r', encoding='utf-8', errors='ignore') as f:
                    log_content = f.read()
                    match = re.search(r'Tests run: (\d+), Failures: (\d+), Errors: (\d+)', log_content)
                    if match:
                        tr, fl, er = map(int, match.groups())
                        rq1_rows.append({'Batch': batch, 'Strategy': strategy, 'TestsRun': tr, 'Failures': fl, 'Errors': er, 'Passed': tr - (fl + er)})

            if os.path.exists(failure_file_path):
                with open(failure_file_path, 'r', encoding='utf-8', errors='ignore') as f:
                    content = f.read()
                    blocks = re.split(r'(?=.*?<<< (?:ERROR|FAILURE)!)', content)

                for block in blocks:
                    clean_block = block.strip()
                    if not clean_block or len(clean_block) < 10 or 'Tests run:' in clean_block:
                        continue

                    matched = False
                    for category, patterns in failure_patterns.items():
                        if any(re.search(p, clean_block, re.IGNORECASE | re.DOTALL) for p in patterns):
                            rq2_failure_counts[strategy][category] += 1
                            matched = True
                            break
                    if not matched:
                        rq2_failure_counts[strategy]['Unknown Error'] += 1

    # Process RQ1 Data
    rq1_df = pd.DataFrame(rq1_rows)
    
    # Calculate Totals for RQ1
    rq1_with_totals = []
    for strategy in strategies:
        strat_subset = rq1_df[rq1_df['Strategy'] == strategy]
        rq1_with_totals.append(strat_subset)
        
        # Sum numeric columns
        strat_totals = strat_subset.sum(numeric_only=True).to_dict()
        strat_totals.update({'Batch': 'TOTAL', 'Strategy': strategy})
        rq1_with_totals.append(pd.DataFrame([strat_totals]))
    
    rq1_final_df = pd.concat(rq1_with_totals, ignore_index=True)

    # Process RQ2 Data
    rq2_rows = []
    all_categories = list(failure_patterns.keys()) + ['Unknown Error']
    for strategy in strategies:
        row = {'Strategy': strategy}
        total_val = 0
        for cat in all_categories:
            val = rq2_failure_counts[strategy][cat]
            row[cat] = val
            total_val += val
        row['Total_Classified_RQ2'] = total_val
        rq2_rows.append(row)
    rq2_df = pd.DataFrame(rq2_rows)

    # Output Results
    print("--- RQ1 Execution Metrics (with Totals) ---")
    display(rq1_final_df)
    
    print("\n--- RQ2 Failure Taxonomy ---")
    display(rq2_df)

    # Save results
    rq1_final_df.to_csv(os.path.join(reports_dir, 'rq1_execution_metrics.csv'), index=False)
    rq2_df.to_csv(os.path.join(reports_dir, 'rq2_failure_taxonomy.csv'), index=False)

analyze_experiment_logs()