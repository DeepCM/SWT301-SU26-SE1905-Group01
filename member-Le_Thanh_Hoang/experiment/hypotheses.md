# Hypotheses - LLM for Acceptance Test Automation (BDD/Gherkin)

## RQ1: Đánh giá năng lực phát hiện lỗi theo ngưỡng
H0: Mô hình LLM mã nguồn mở được tinh chỉnh kết hợp Few-shot KHÔNG đạt Mutation Score >= 80%
H1: Mô hình LLM mã nguồn mở được tinh chỉnh kết hợp Few-shot ĐẠT Mutation Score >= 80%
Statistical test dự kiến: Wilcoxon signed-rank


## RQ2: Đánh giá tính hợp lệ của kịch bản sinh ra

H0: Mô hình LLM mã nguồn mở được tinh chỉnh kết hợp Few-shot KHÔNG đạt Tỷ lệ hợp lệ cú pháp (Syntax Validity) >= 95%
H1: Mô hình LLM mã nguồn mở được tinh chỉnh kết hợp Few-shot ĐẠT Tỷ lệ hợp lệ cú pháp (Syntax Validity) >= 95%.
Statistical test dự kiến: Binomial exact test

## RQ3: So sánh hiệu suất với hệ thống cơ sở
H0: Mô hình LLM tinh chỉnh (Intervention) KHÔNG có sự khác biệt hoặc thấp hơn về Mutation Score so với phương pháp Zero-shot trên LLM thương mại (Baseline)
H1: Mô hình LLM tinh chỉnh (Intervention) ĐẠT Mutation Score cao hơn có ý nghĩa thống kê so với phương pháp Zero-shot trên LLM thương mại (Baseline)
Statistical test dự kiến: Mann-Whitney U