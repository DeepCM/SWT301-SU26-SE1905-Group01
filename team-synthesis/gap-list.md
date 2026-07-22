# Gap Statement - LLM for Acceptance Test Automation (BDD/Gherkin)
**Thành viên:** Nguyễn Hoàng Gia Thanh
**Ngày thực hiện:** 2026-06-07
Evidence table: N = 14 papers

## Các khoảng trống phát hiện

### GAP-T (Technology): Chưa có nghiên cứu nào áp dụng LLM vào sinh BDD scenario kết hợp đồng thời với kiểm soát ảo giác (hallucination mitigation) và đánh giá chất lượng tự động trong một pipeline thống nhất

**Bằng chứng:** Rathnayake et al. (2026) dùng GPT-4 / Claude 3 / Gemini để sinh BDD scenario nhưng không có cơ chế hallucination mitigation; Barathidass & Namburu (2026) có hallucination mitigation (abstract-class-based DOM referencing) nhưng sinh E2E test cho CRUD UI, không phải BDD/Gherkin scenario từ yêu cầu nghiệp vụ; Fonseca et al. (2025) dùng DeepSeek-R1 + DeepSeek-Coder-V2 + Gemma3:1b theo pipeline đa mô hình nhưng chỉ áp dụng cho Flutter mobile, không tổng quát hoá; Karpurapu et al. (2024) so sánh GPT-3.5/GPT-4/PaLM-2/Llama-2 nhưng chỉ đo syntactic correctness, không có hallucination mitigation hay LLM-as-evaluator; Camilo et al. (2025) và Brito et al. (2025) sinh test artifact nhưng không có bất kỳ cơ chế kiểm soát hallucination nào. Không có paper nào trong 14 kết hợp cả ba yếu tố: sinh BDD Gherkin + hallucination mitigation + LLM-based quality evaluation trong một hệ thống duy nhất.

### GAP-M (Metric): Các metric đánh giá chất lượng BDD scenario hiện tại hoặc quá phụ thuộc vào text similarity (tương quan yếu với human judgment) hoặc chỉ đo executability mà bỏ qua chất lượng ngữ nghĩa và nghiệp vụ

**Bằng chứng:** Rathnayake et al. (2026) chứng minh BLEU/METEOR/ROUGE-L có tương quan yếu với human evaluation (Spearman ρ < 0.30), BERTScore chỉ đạt mức trung bình (ρ = 0.40–0.48); chỉ DeepSeek-as-evaluator đạt ρ = 0.72 nhưng chưa được paper nào khác trong bộ 14 áp dụng. Fonseca et al. (2025) và Karpurapu et al. (2024) chỉ đo syntactic correctness. Tiwari (2025) và Barathidass & Namburu (2026) chỉ dùng KPI kỹ thuật. Mendoza et al. (2024) và Almeyda et al. (2025) dùng human Likert judgment chủ quan không có inter-rater reliability. Kavuri (2022) đo semantic accuracy nhưng không báo cáo correlation với human judgment. Không có paper nào trong 14 đề xuất bộ metric chuẩn đo đồng thời syntactic correctness + semantic alignment + business relevance với tương quan cao và có thể kiểm định thống kê.

### GAP-D (Dataset): Thiếu dataset BDD/Gherkin scenario công khai, đa domain, có cặp (user story → ground-truth Gherkin) đủ lớn để làm benchmark so sánh giữa các phương pháp

**Bằng chứng:** Rathnayake et al. (2026) là paper duy nhất có dataset BDD công khai (500 samples) nhưng single-company, single-domain (Digital Asset Management). Fonseca et al. (2025) chỉ dùng 13 JIRA issues từ BMW. Karpurapu et al. (2024) dùng ~50 user stories không công khai. Mendoza et al. (2024) chỉ có 5 BDD scenarios. Almeyda et al. (2025) dùng 50 user stories không có ground-truth Gherkin kèm theo. Al-Azzoni et al. (2025) dùng smart contract domain đặc thù không tổng quát hoá. Wang et al. (2020) dùng hệ thống nhúng ô tô, không công khai. Không có paper nào trong 14 dùng chung một benchmark dataset, khiến so sánh trực tiếp giữa các phương pháp là không khả thi.

### GAP-S (Shared Limitation): Quy mô dataset nhỏ và phạm vi domain hẹp là hạn chế được thừa nhận bởi đa số các nghiên cứu, cho thấy kết quả hiện tại không đủ cơ sở để tổng quát hoá

**Bằng chứng:** Ít nhất 9/14 paper thừa nhận một trong các hạn chế sau: single-domain dataset (Rathnayake et al. 2026, Fonseca et al. 2025, Barathidass & Namburu 2026, Al-Azzoni et al. 2025, Wang et al. 2020); sample size quá nhỏ để statistical testing (Brito et al. 2025 n=12, Mendoza et al. 2024 n=5, Camilo et al. 2025 n=13, Franzosi et al. 2025 n=12); thiếu generalisability sang domain/platform khác (Kavuri 2022, Li & Zheng 2025). Đây là hạn chế có tính hệ thống trong toàn bộ literature, không phải của riêng một nhóm nghiên cứu.

## Phát biểu GAP tổng hợp

Mặc dù 14 nghiên cứu được review đã chứng minh LLM có khả năng sinh BDD/acceptance test artifact với tỷ lệ syntactic correctness cao, vẫn chưa tồn tại một framework thống nhất nào đồng thời giải quyết ba vấn đề cốt lõi: kiểm soát hallucination trong quá trình sinh Gherkin scenario từ yêu cầu nghiệp vụ, đánh giá chất lượng đa chiều với metric có tương quan cao với human judgment (ρ ≥ 0.60), và tổng quát hoá trên nhiều domain thông qua benchmark dataset có thể tái lập — ba khoảng trống này cùng nhau tạo ra rào cản lớn cho việc áp dụng LLM vào BDD automation ở quy mô công nghiệp.