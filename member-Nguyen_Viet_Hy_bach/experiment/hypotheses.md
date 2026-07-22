# Hypotheses — LLM for Acceptance Test Automation (BDD/Gherkin)

**RQ1:** Prompt strategy nào (zero-shot / few-shot / CoT) khi áp dụng lên GPT-4o đạt AC coverage cao nhất trên tập 50 user stories?

H0: Không có sự khác biệt có ý nghĩa thống kê về AC coverage giữa 3 prompt strategy (zero-shot, few-shot, CoT) khi GPT-4o sinh Gherkin scenario từ user story

H1: Ít nhất một prompt strategy đạt AC coverage cao hơn các strategy còn lại một cách có ý nghĩa thống kê

Statistical test dự kiến: Friedman test (so sánh ≥ 3 điều kiện liên quan, output liên tục, không giả định phân phối chuẩn) → nếu có ý nghĩa, post-hoc Wilcoxon signed-rank với Bonferroni correction để xác định cặp nào khác biệt

---

**RQ2:** Prompt strategy tốt nhất từ RQ1 có đạt cosine semantic similarity ≥ 0.85 so với ground-truth Gherkin do expert tester viết không?

H0: μ_similarity ≤ 0.85 — GPT-4o với prompt strategy tốt nhất KHÔNG đạt ngưỡng semantic similarity yêu cầu

H1: μ_similarity > 0.85 — GPT-4o với prompt strategy tốt nhất ĐẠT ngưỡng semantic similarity yêu cầu

Statistical test dự kiến: Wilcoxon signed-rank test (one-tailed, so sánh median mẫu với ngưỡng 0.85) · α = 0.05

---