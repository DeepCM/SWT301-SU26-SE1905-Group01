# Gap Statement - LLM for Acceptance Test Automation (BDD/Gherkin)
Evidence table: N = 5 papers

## Các khoảng trống phát hiện

### GAP-T (Technology): Thiếu nghiên cứu về việc tinh chỉnh (fine-tuning) các mô hình ngôn ngữ trên dữ liệu đặc thù và các chiến lược prompt tối ưu cho kịch bản BDD.
**Bằng Chứng**: Ở cột Tool/LLM, hầu hết các nghiên cứu tập trung vào việc sử dụng các mô hình thương mại đa dụng (general-purpose) cỡ lớn (Paper 1, 2, 4, 5 sử dụng họ GPT như GPT-4 Turbo, GPT-4o-mini, GPT-5). Mặc dù Paper 5 có thử nghiệm Few-shot, nhưng phương pháp chủ đạo vẫn là prompting thông thường. Điển hình nhất, Paper 2 (AST, 2025) đã nêu rõ trong phần Hạn chế/Future Work về sự thiếu sót này khi đề xuất "Cần thực hiện các nghiên cứu huấn luyện mô hình trên các dataset đặc thù của domain". Ngoài ra, Paper 4 (SBES, 2025) cũng chỉ ra sự cần thiết phải "nghiên cứu thêm trên các BDD Scenarios (Gherkin syntax)" và "thử nghiệm các chiến lược prompt khác".



### GAP-M (Metric): Thiếu các độ đo đánh giá khả năng phát hiện lỗi thực tế (Fault Detection Capability) của các kịch bản kiểm thử được sinh ra.
**Bằng chứng:** Ở cột Metric, các nghiên cứu hiện tại chủ yếu đo lường tính đúng đắn về mặt cú pháp (Syntactic Correctness ở Paper 2, 3, 5), tỷ lệ thực thi (Executability ở Paper 3) hoặc độ phủ phần tử UI (Element Coverage ở Paper 4). Gần như chưa có nghiên cứu nào đo lường xem kịch bản Gherkin sinh ra có thực sự bắt được bug hay không. Cụ thể, Paper 1 (CAiSE, 2026) đã nhấn mạnh ở cột Hạn chế rằng hệ thống "không đánh giá khả năng phát hiện lỗi (fault detection capability)" và đề xuất các kỹ thuật nâng cao như gieo rắc lỗi (fault seeding) hoặc kiểm thử đột biến (mutation testing) để khỏa lấp khoảng trống này.


### GAP-D (Dataset): Kích thước mẫu đánh giá còn nhỏ lẻ (Small Sample Size) và bị giới hạn tính tổng quát (Domain Bias).
Bằng chứng: Ở cột Dataset, quy mô dữ liệu của các nghiên cứu hiện tại rất nhỏ để có thể đại diện cho các hệ thống phức tạp: Paper 2 chỉ dùng 13 issues/50 kịch bản Gherkin, Paper 4 dùng 12 test cases, và Paper 5 dùng khoảng 50 user stories. Về mặt domain, Paper 2 và Paper 3 bị bó hẹp trong lĩnh vực công nghiệp ô tô (Automotive/BMW app). Cả Paper 2 và Paper 4 đều tự nêu Hạn chế (Threats to Validity) liên quan đến "Sample Size Limitations" và "Nguy cơ không phản ánh đúng các hệ thống có quy mô lớn", cho thấy nhu cầu cấp thiết về một tập dữ liệu chuẩn (benchmark dataset) đa miền và quy mô lớn hơn cho BDD/Gherkin.


Phát biểu GAP tổng hợp
Mặc dù các LLM đa dụng đã thể hiện khả năng sinh cú pháp Gherkin/Acceptance Test với tỷ lệ hợp lệ cao trên các dự án quy mô nhỏ, các nghiên cứu hiện tại vẫn chưa đánh giá được hiệu quả thực sự của các kịch bản này trong việc phát hiện lỗi phần mềm (fault detection capability). Đồng thời, việc ứng dụng các mô hình này trên quy mô công nghiệp lớn vẫn bị cản trở bởi sự thiếu hụt các mô hình được huấn luyện chuyên sâu (fine-tuned) cho miền BDD và hạn chế về độ lớn cũng như tính đa dạng của các tập dữ liệu đánh giá (datasets).







