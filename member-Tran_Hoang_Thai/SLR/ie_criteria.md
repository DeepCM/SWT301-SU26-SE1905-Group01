# IE Criteria - LLM for Acceptance
Test Automation (BDD/Gherkin)
** Thành viên :** Trần Hoàng Thái
**RQ:**Liệu GPT-4o có khả năng tạo ra các Gherkin test case từ user story theo phương pháp zero-shot đạt điểm số BLEU ≥ 0.70 hay không?
**PICO Framework:** P=Việc tạo Gherkin test case từ user story | I=Sử dụng mô hình GPT-4o với phương pháp zero-shot|C=Ngưỡng chất lượng tham chiếu (BLEU ≥ 0.70)|O=Khả năng đạt hoặc vượt ngưỡng điểm số BLEU.

---

## Inclusion Criteria (IC) - Paper phải thỏa mãn TẤT CẢ
| Mã | Tiêu chí |
|:---|:---|
| **IC-L** | Viết bằng tiếng Anh. |
| **IC-Y** | Xuất bản từ 2020 đến nay (Lý do: LLM thế hệ GPT-3+ phổ biến từ 2020). |
| **IC-T** | Đăng trên conference hoặc journal (không phải blog, thesis, hay báo cáo kỹ thuật). |
| **IC-P** | Về task: Sinh test case tự động (unit test, acceptance test, Gherkin/BDD) từ yêu cầu người dùng (user stories/requirements). |
| **IC-I** | Dùng kỹ thuật: LLM, NLP, hoặc AI-based (GPT, BERT, T5, LLaMA và tương đương). |
| **IC-E** | Có ít nhất 1 con số kết quả định lượng trong Table hoặc Figure của paper gốc. |

---

## Exclusion Criteria (EC) - Loại nếu BẤT KỲ điều kiện nào đúng
| Mã | Tiêu chí |
|:---|:---|
| **EC-D** | Trùng lặp với paper đã có trong danh sách. |
| **EC-A** | Không truy cập được full-text. |
| **EC-S** | Dưới 4 trang (extended abstract, poster, short paper). |
| **EC-N** | Không có thực nghiệm (position paper, vision paper, tutorial). |
| **EC-0** | Không liên quan đến acceptance test, BDD/Gherkin, user story. |