# Gap Statement — LLM-Based BDD/Acceptance Test Generation (Gherkin)
Evidence table: N = 7 papers

## Các khoảng trống phát hiện

### GAP-T (Technology): Chưa có nghiên cứu nào đánh giá tác động của prompt strategy đến chất lượng Gherkin BDD scenario sinh ra từ user story nghiệp vụ tổng quát

**Bằng chứng (cột Tool/LLM):**
Mendoza et al. (2024) so sánh 4 LLM nhưng chỉ với một prompt cố định, không thay đổi strategy — không rõ kết quả thay đổi thế nào nếu dùng few-shot hay chain-of-thought. Tiwari (2025) dùng Custom AI fine-tuned nhưng không công bố prompt hay kiến trúc, không tái lập được. Almeyda et al. (2025) kết hợp Gemini 1.5 Pro + GPT-4 trong pipeline AIDTG nhưng không tách biệt đóng góp từng model hay từng bước prompt. Al-Azzoni et al. (2025) — paper duy nhất so sánh đa LLM có kiểm soát — thực hiện trên smart contract/MDE, không phải user story nghiệp vụ tổng quát. Li & Zheng (2025) và Wang et al. (2020) không sinh Gherkin mà sinh test case từ use case specification / UML. 
**Không paper nào** thực hiện ablation study về prompt strategy (zero-shot / few-shot / CoT) trên cùng một LLM để xác định yếu tố nào ảnh hưởng chất lượng Gherkin output.

---

### GAP-M (Metric): Chưa có nghiên cứu nào đo mức độ bao phủ acceptance criteria (AC coverage) của Gherkin scenario được sinh ra so với user story gốc

**Bằng chứng (cột Metric):**
- Mendoza et al. (2024): Đo "Coverage" trong Likert scale — nhưng đây là đánh giá cảm quan của con người về độ bao phủ, không phải đo traceability có cấu trúc giữa AC trong user story và scenario được sinh.
- Almeyda et al. (2025): Đo "Functional Correctness" (91.9%) theo expert judgment tổng thể — không truy vết từng acceptance criterion nào được/không được bao phủ.
- Al-Azzoni et al. (2025): Đo "Identified Test Cases %" (ITC) — gần nhất với AC coverage, nhưng chỉ khả thi vì smart contract model có ground-truth cố định và đóng; không áp dụng được cho user story mở với AC biến đổi.
- Li & Zheng (2025): Đo Recall (76.92%–87.18%) của test case so với use case specification — đo ở cấp test case, không ở cấp Gherkin scenario; hơn nữa áp dụng cho UCS không phải user story Agile.
- Tiwari (2025), Kavuri (2022), Wang et al. (2020): Không đo AC coverage.

**Không paper nào** đo tỷ lệ acceptance criteria trong user story gốc được phản ánh tường minh trong Gherkin scenario sinh ra — tức là không có metric traceability AC→Scenario nào được đề xuất hay đo lường.

---

### GAP-D (Dataset): Thiếu dataset BDD/Gherkin scenario công khai, đa domain, có cả user story lẫn ground-truth Gherkin để làm benchmark so sánh giữa các phương pháp

**Bằng chứng (cột Dataset):**
- Mendoza et al. (2024): 5 BDD scenarios (S1–S5) — quá nhỏ để tổng quát hóa.
- Li & Zheng (2025): 1 web store (GAMMA-J) — single-system, có công khai.
- Tiwari (2025): 100 ca thực nghiệm (tài chính, Web/Mobile, API) — không công khai dataset cụ thể.
- Almeyda et al. (2025): 50 User Stories từ Agile backlog thực tế — không công khai, không có ground-truth Gherkin kèm theo.
- Kavuri (2022): 120 yêu cầu từ GitHub/Jira cho Selenium/PyTest — không phải Gherkin dataset, không công khai.
- Al-Azzoni et al. (2025): 2 smart contract model (FTA, Project Review), 124 kịch bản — domain đặc thù (blockchain), không tổng quát.
- Wang et al. (2020): BodySense + HOD (hệ thống nhúng ô tô), 192 test case — domain rất hẹp, không công khai.

**Không paper nào** cung cấp dataset công khai gồm cặp (user story → ground-truth Gherkin scenario) đa domain, khiến so sánh trực tiếp giữa các phương pháp là không khả thi.

---

## Phát biểu GAP tổng hợp

Tất cả 7 papers được review đều sinh acceptance test artifact từ yêu cầu phần mềm (user story, use case specification, hoặc model đặc thù) bằng LLM hoặc NLP tool, và đo hiệu quả chủ yếu qua thời gian thực hiện, tỷ lệ chạy thành công, hoặc human judgment chủ quan — nhưng không paper nào kiểm soát được biến độc lập là prompt strategy, đo AC coverage ở cấp Gherkin scenario, hay cung cấp dataset benchmark tái lập được.

Tuy nhiên, KHÔNG paper nào:
1. Thực hiện ablation study về prompt strategy (zero-shot / few-shot / chain-of-thought) để xác định yếu tố nào ảnh hưởng chất lượng Gherkin BDD sinh ra từ user story — biến này bị lẫn hoàn toàn vào kết quả tổng hợp
2. Đo AC coverage — tỷ lệ acceptance criteria trong user story gốc được phản ánh tường minh trong Gherkin scenario sinh ra — metric traceability này không có trong bất kỳ paper nào của bộ 7
3. Sử dụng dataset benchmark công khai đa domain gồm cặp (user story → ground-truth Gherkin) để kết quả có thể được so sánh và tái lập bởi nghiên cứu khác

→ **GAP:** Chưa có nghiên cứu nào phân lập ảnh hưởng của prompt strategy đến chất lượng Gherkin BDD scenario sinh từ user story, đo AC coverage như metric chính, và thực nghiệm trên dataset benchmark đa domain có thể tái lập — ba khoảng trống này cùng nhau khiến các kết quả hiện tại không so sánh được với nhau và không phản ánh được mức độ sẵn sàng triển khai trong môi trường Agile thực tế.

→ **Contribution:** Nghiên cứu này sẽ đánh giá tác động của 3 prompt strategy (zero-shot, few-shot, chain-of-thought) lên chất lượng Gherkin BDD scenario sinh từ user story, đo AC coverage và semantic similarity (ngưỡng ≥ 0.85 do course instructor đặt — không xuất hiện tường minh trong bất kỳ paper nào của bộ 7) như primary metrics bên cạnh expert quality score, trên bộ dataset tự xây dựng gồm 50 cặp (user story → ground-truth Gherkin) từ ≥3 domain khác nhau.