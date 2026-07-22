# GAP Analysis — LLM for Acceptance Test Automation (BDD/Gherkin)
Evidence table: N = 7 papers | Ngày: 2026-06-07

## Bảng GAP

| Cột | Phát hiện | Loại GAP | Phản chứng |
|---|---|---|---|
| Tool/LLM | Không paper nào kiểm soát biến prompt strategy (zero-shot / few-shot / CoT) trên cùng một LLM — biến này bị lẫn vào kết quả tổng hợp trong tất cả 7 papers | GAP-T | ✅ Kiểm tra 7 paper |
| Metric | Không paper nào đo AC coverage — tỷ lệ acceptance criteria trong user story gốc được phản ánh tường minh trong Gherkin scenario sinh ra | GAP-M | ✅ Kiểm tra 7 paper |
| Dataset | Không paper nào cung cấp dataset công khai gồm cặp (user story → ground-truth Gherkin) đa domain | GAP-D | ✅ Kiểm tra 7 paper |
| Hạn chế | Dataset nhỏ / domain hẹp lặp ở 4/7 papers; cần human oversight lặp ở 3/7 papers | GAP-S | ✅ ceil(0.4×7) = 3 paper — đạt ngưỡng |

## GAP Chính: GAP-T
**Phát biểu:** Chưa có nghiên cứu nào đánh giá tác động của prompt strategy đến chất lượng Gherkin BDD scenario sinh ra từ user story nghiệp vụ tổng quát trên cùng một LLM.

### Bảng kiểm tra phản chứng — GAP-T

| Paper | Đã làm ablation study về prompt strategy không? | Ghi chú |
|---|---|---|
| Mendoza et al. (2024) | Không | So sánh 4 LLM nhưng chỉ với prompt cố định |
| Li & Zheng (2025) | Không | Chỉ dùng GPT-4 với một prompt strategy duy nhất |
| Tiwari (2025) | Không | Custom AI fine-tuned, không công bố prompt hay kiến trúc — không tái lập |
| Almeyda et al. (2025) | Không | Pipeline AIDTG gộp Gemini 1.5 Pro + GPT-4, không tách biệt phân tích nhiều prompt strategy |
| Kavuri (2022) | Không | So sánh 3 LLM nhưng prompt cố định, sử dụng zero-shot và few-shot nhưng không phải phân tích giữa 2 approach |
| Al-Azzoni et al. (2025) | Không | So sánh đa LLM có kiểm soát nhưng trên smart contract/MDE — không phải user story nghiệp vụ |
| Wang et al. (2020) | Không | Rule-based NLP, không phải LLM — không áp dụng |

→ **Kết luận: XÁC NHẬN GAP-T** — Không paper nào thực hiện ablation study về prompt strategy cho Gherkin BDD generation từ user story.

## GAP Secondary: GAP-M — AC Coverage
**Phát biểu:** Chưa có nghiên cứu nào đo mức độ bao phủ acceptance criteria (AC coverage) của Gherkin scenario sinh ra so với user story gốc.

### Bảng kiểm tra phản chứng — GAP-M

| Paper | Đo AC coverage không? | Ghi chú |
|---|---|---|
| Mendoza et al. (2024) | Không | Đo trong Likert scale — cảm quan, không đo traceability có cấu trúc |
| Li & Zheng (2025) | Gần — Recall 76.92%–87.18% | Đo ở cấp test case so với UCS, không phải Gherkin scenario từ user story Agile |
| Tiwari (2025) | Không | Chỉ đo test coverage % tổng thể, không truy vết từng AC |
| Almeyda et al. (2025) | Không | "Functional Correctness" 91.9% là expert judgment tổng thể |
| Kavuri (2022) | Không | Đo Coverage nhưng cho Selenium/PyTest script, không phải Gherkin |
| Al-Azzoni et al. (2025) | Gần — ITC % | Chỉ khả thi vì smart contract có ground-truth đóng; không áp dụng cho user story mở |
| Wang et al. (2020) | Gần — Subtype Coverage | Áp dụng cho hệ thống nhúng với OCL model cố định, không tổng quát |

→ **Kết luận: XÁC NHẬN GAP-M** — Không paper nào đo AC coverage ở cấp Gherkin scenario từ user story Agile với AC biến đổi.

## Chi tiết kiểm tra phản chứng 
GAP tuyên bố: Không paper nào kiểm soát biến prompt strategy trên cùng một LLM để đánh giá tác động đến chất lượng Gherkin BDD.

| Paper | Đã làm không? | Ghi chú chi tiết |
|---|---|---|
| Mendoza et al. (2024) | Không | Thay đổi LLM (biến #1) nhưng giữ nguyên prompt (biến #2 không kiểm soát) |
| Li & Zheng (2025) | Không | Một LLM, một prompt, không có ablation |
| Tiwari (2025) | Không | Prompt không công bố → không tái lập → không thể verify |
| Almeyda et al. (2025) | Không | Pipeline phức hợp không tách biệt được contribution của từng prompt step |
| Kavuri (2022) | Không | Thay đổi LLM nhưng không thay đổi prompt strategy |
| Al-Azzoni et al. (2025) | Không | Kiểm soát LLM nhưng domain sai (smart contract ≠ user story) |
| Wang et al. (2020) | Không | Rule-based, không áp dụng |

→ **Kết luận: XÁC NHẬN** — GAP-T hợp lệ.

## Feasibility Check — GAP Chính

| Tiêu chí | Mức | Ghi chú |
|---|---|---|
| Dataset | ⚠️ | Không có benchmark công khai; cần crawl GitHub repos có `.feature` file + Connextra user stories — ước tính < 1 tuần |
| Tool/API | ✅ | GPT-4o API: 50 samples × 3 strategies × ~$0.03/call ≈ $4.5 tổng — cần trả tiền nhưng < $5 |
| Compute | ✅ | Inference qua API; đo cosine similarity bằng sentence-transformers trên CPU hoặc Colab T4 free |
| Ground truth | ⚠️ | Cần 50 Gherkin ground-truth — ưu tiên dùng `.feature` từ open-source BDD repos để giảm annotation; ước tính ≤ 5 giờ review/verify |
| Skills | ✅ | sentence-transformers, OpenAI API, behave — đều có tutorial sẵn; ablation study 3 strategy là design đơn giản |
| Thời gian | ✅ | 150 API calls (3 strategy × 50 samples) + đo metric ≈ 1–2 tuần; xong với buffer ≥ 1 tuần dự phòng |
| Contribution | ✅ | Kết quả âm (không strategy nào đạt ngưỡng) vẫn là baseline đầu tiên cho ablation study Gherkin BDD — có giá trị báo cáo |

**Kết quả:** 0 ❌, 2 ⚠️ → **An toàn — tiếp tục với GAP-T**
