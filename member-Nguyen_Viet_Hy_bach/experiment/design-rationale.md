# Experiment Design Rationale — LLM for Acceptance Test Automation (BDD/Gherkin)
Ngày: 2026-06-07 | GAP source: SLR/gap-analysis.md

## Bảng Quyết Định

| Quyết định | Giá trị | Nguồn gốc |
|---|---|---|
| LLM/Tool | GPT-4o (gpt-4o-2024-08-06) | GAP-T — cột Tool/LLM: Mendoza et al. (2024) và Kavuri (2022) chứng minh GPT-4 dẫn đầu nhất quán; Al-Azzoni et al. (2025) là paper duy nhất dùng GPT-4o trong so sánh đa LLM có kiểm soát — model GPT thế hệ tiếp theo tự nhiên cần đánh giá |
| Dataset | 50 user stories Connextra format, ≥ 3 domain SE (e-commerce, fintech, mobile app); crawl từ GitHub repos có `.feature` file công khai, bổ sung ground-truth Gherkin | GAP-D — cột Dataset: 4/7 papers dataset đơn domain < 15 samples; Almeyda et al. (2025) là paper gần nhất dùng 50 US từ Agile backlog nhưng không công khai và không có ground-truth Gherkin |
| Metric chính | AC coverage — tỷ lệ acceptance criteria trong user story gốc được phản ánh tường minh trong ≥ 1 Gherkin scenario sinh ra; tính bằng: (số AC được bao phủ) / (tổng số AC trong user story) | GAP-M — cột Metric: không paper nào đo metric này; gần nhất là Al-Azzoni et al. (2025) với ITC% nhưng chỉ trên smart contract domain đóng |
| Metric phụ | Cosine semantic similarity (sentence-transformers, model all-MiniLM-L6-v2) giữa Gherkin sinh ra và ground-truth expert-written | Kế thừa từ RQ ban đầu (threshold ≥ 0.85 set by course instructor — Case 3); phụ trợ cho AC coverage để đánh giá chất lượng ngôn ngữ |
| Baseline type | Absolute threshold cho AC coverage; Human-level (expert-written Gherkin) cho cosine similarity | Claim type RQ: (1) AC coverage → không có system so sánh → absolute threshold; (2) similarity → so với ground-truth expert → human-level |
| Threshold RQ1 (AC coverage) | ≥ 0.80 — Case 2: floor value từ Li & Zheng (2025) Recall = 76.92% (thấp nhất trong bảng cho metric gần nhất với coverage); làm tròn lên 80% vì đây là metric traceability ở cấp thô hơn Recall | Case 2 — floor = 76.92% từ Li & Zheng (2025), threshold = 80% (làm tròn). Ghi rõ: "floor=76.92% từ Li & Zheng (2025), threshold=80%" |
| Threshold RQ2 (cosine similarity) | ≥ 0.85 — Case 3: không paper nào báo cáo cosine similarity score cho Gherkin; threshold set by course instructor; sẽ verify bằng mini-pilot 5–10 sample trước proposal | Case 3 — không có kết quả số → chạy mini-pilot PRE-PROPOSAL để confirm feasibility |
| Pipeline base | Almeyda et al. (2025) — evaluation paradigm gần nhất: dùng LLM sinh test artifact từ 50 Agile user stories, đo expert quality; thích nghi bằng cách thêm ablation study 3 strategy và thay metric bằng AC coverage + cosine similarity | Cột Tool/LLM + Metric: paper duy nhất dùng Agile user story thực tế ở quy mô 50 US; thay đổi: (1) thêm 3 prompt strategy thay vì 1 pipeline cố định, (2) thay Expert Quality (1-5) bằng AC coverage, (3) thêm cosine similarity tự động |

## Lý giải Threshold

**Threshold RQ1: AC coverage ≥ 0.80**
- Case 2 — có kết quả số nhưng không có ngưỡng tường minh
- Li & Zheng (2025) báo cáo Recall = 76.92% (thấp nhất) đến 87.18% (cao nhất) cho test case so với use case specification — metric gần nhất với AC coverage trong literature
- floor = 76.92% từ Li & Zheng (2025) → threshold = 80% (làm tròn lên vì AC coverage đo ở cấp thô hơn, dễ đạt hơn Recall)
- Ghi rõ: "floor=76.92% từ Li & Zheng (2025), threshold=80%"

**Threshold RQ2: cosine similarity ≥ 0.85**
- Case 3 — không paper nào đo cosine similarity cho Gherkin scenario
- Kavuri (2022) có Semantic Accuracy = 90% nhưng là human-labeled, không phải embedding score — không thể dùng làm floor
- Threshold 0.85 set by course instructor
- Sẽ chạy mini-pilot 5–10 sample để verify phân phối thực tế trước khi nộp proposal; nếu median pilot < 0.70 → downscope threshold hoặc đổi model embedding

