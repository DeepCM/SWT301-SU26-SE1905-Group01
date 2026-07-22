# Hypotheses Draft — LLM for Acceptance Test Automation (BDD/Gherkin)
Ngày: 2026-06-07


## RQ1 — AC Coverage

**RQ1:** Prompt strategy nào trong số zero-shot, few-shot và chain-of-thought khi áp dụng lên GPT-4o (temperature = 0) đạt AC coverage ≥ 0.80 khi sinh Gherkin BDD scenario từ user story Connextra?

H0: GPT-4o (temperature = 0) với bất kỳ prompt strategy nào KHÔNG đạt AC coverage ≥ 0.80 trên tập 50 user stories (tức là median AC coverage ≤ 0.80)

H1: Ít nhất một prompt strategy (zero-shot / few-shot / CoT) khi áp dụng lên GPT-4o ĐẠT AC coverage > 0.80 (median AC coverage > 0.80)

Statistical test dự kiến: Friedman test (so sánh 3 điều kiện liên quan, output liên tục, không giả định phân phối chuẩn) → post-hoc Wilcoxon signed-rank với Bonferroni correction (α = 0.05 / 3 = 0.017) nếu Friedman có ý nghĩa (α = 0.05)


## RQ2 — Cosine Semantic Similarity

**RQ2:** Prompt strategy tốt nhất từ RQ1 khi áp dụng lên GPT-4o (temperature = 0) có đạt cosine semantic similarity ≥ 0.85 so với ground-truth Gherkin do expert tester viết không?

H0: GPT-4o (temperature = 0) với prompt strategy tốt nhất KHÔNG đạt cosine semantic similarity ≥ 0.85 so với ground-truth expert-written Gherkin (tức là median similarity ≤ 0.85)

H1: GPT-4o (temperature = 0) với prompt strategy tốt nhất ĐẠT cosine semantic similarity > 0.85 so với ground-truth expert-written Gherkin (median similarity > 0.85)

Statistical test dự kiến: Wilcoxon signed-rank test (one-tailed, so sánh median mẫu với ngưỡng 0.85) (α = 0.05)
