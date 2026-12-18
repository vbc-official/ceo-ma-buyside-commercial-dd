# Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-ma-buyside-commercial-dd` | **Giấy phép:** MIT

Hướng dẫn CEO bên mua thực hiện Thẩm định thương mại (CDD) trước khi xuống tiền M&A: kiểm chứng quy mô thị trường thực, chất lượng doanh thu, độ trung thành khách hàng, năng lực cạnh tranh và kế hoạch tích hợp sau sáp nhập (PMI).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp chuẩn bị mua lại đối thủ cạnh tranh, nhà cung cấp trong chuỗi giá trị hoặc đầu tư chi phối một công ty cùng ngành.
- Cần kiểm chứng xem con số tăng trưởng doanh thu đẹp trong hồ sơ chào bán của bên bán có thực chất và bền vững hay không.
- Ban giám đốc cần cơ sở định giá thực tế và phát hiện các 'cờ đỏ' thương mại trước khi ký Hợp đồng mua bán (SPA).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-ma-buyside-commercial-dd` để thực hiện: Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khung Thẩm định thương mại M&A (Commercial Due Diligence - Market, Customer, Competitor, Business Plan Verification).
- Luật Cạnh tranh 2018 và Nghị định 35/2020/NĐ-CP (kiểm tra ngưỡng thông báo tập trung kinh tế trước khi hoàn tất M&A).
- Nguyên tắc lập kế hoạch Tích hợp sau sáp nhập (Post-Merger Integration - PMI 100 ngày đầu).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Dữ liệu bán hàng chi tiết (Cohort & SKU)** | Doanh thu theo từng khách hàng, từng sản phẩm/khu vực trong 24-36 tháng gần nhất. |
| **Bản kế hoạch kinh doanh của bên bán** | Dự báo tăng trưởng doanh thu, giá bán và giả định thị trường của mục tiêu M&A. |
| **Danh sách khách hàng & Đối tác lớn** | Top 10-20 khách hàng chiếm tỷ trọng doanh thu cao nhất (phục vụ phỏng vấn kiểm chứng). |
| **Luận điểm cộng hưởng (Synergy Thesis)** | Lý do chiến lược bên mua muốn thâu tóm (bán chéo sản phẩm, gom thị phần, tiết kiệm chi phí). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Dữ liệu bán hàng chi tiết (Cohort & SKU)": "<Doanh thu theo từng khách hàng, từng sản phẩm/kh>",
  "Bản kế hoạch kinh doanh của bên bán": "<Dự báo tăng trưởng doanh thu, giá bán và giả địn>",
  "Danh sách khách hàng & Đối tác lớn": "<Top 10-20 khách hàng chiếm tỷ trọng doanh thu ca>",
  "Luận điểm cộng hưởng (Synergy Thesis)": "<Lý do chiến lược bên mua muốn thâu tóm (bán chéo>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm chứng quy mô thị trường (TAM/SAM/SOM) và Động lực ngành
  - Độc lập kiểm tra tốc độ tăng trưởng thực tế của phân khúc thị trường mà công ty mục tiêu đang phục vụ (không tin nguyên văn số liệu trong Pitch Deck của bên bán).
  - Đánh giá rủi ro thay đổi công nghệ, quy định pháp lý hoặc hành vi tiêu dùng có thể làm thu hẹp thị trường trong 3-5 năm tới.

### Bước 2: Phân tích chất lượng doanh thu (Quality of Revenue) và Độ tập trung
  - Phân tách doanh thu định kỳ (Recurring) và doanh thu một lần (One-off); kiểm tra xem doanh thu gần đây có bị 'bơm' bằng cách bán hạ giá hoặc nới lỏng công nợ trước khi bán công ty không.
  - Tính tỷ lệ tập trung khách hàng (Top 5/Top 10 khách hàng) và mức độ rủi ro nếu các khách hàng này rời bỏ sau khi đổi chủ.

### Bước 3: Phỏng vấn khách hàng, đối thủ và cựu nhân sự (Expert & Customer Calls)
  - Thực hiện phỏng vấn ẩn danh hoặc chính thức (với sự đồng ý của bên bán ở giai đoạn phù hợp) các khách hàng hiện hữu và khách hàng đã rời bỏ để đo mức độ hài lòng (NPS) và lý do thực sự chọn mua.
  - So sánh năng lực sản phẩm, giá cả và uy tín thương hiệu của công ty mục tiêu với 3 đối thủ sát sườn nhất.

### Bước 4: Kiểm tra tính khả thi của Kế hoạch kinh doanh và Giá trị cộng hưởng (Synergy)
  - Đối chiếu giả định tăng trưởng của bên bán với năng lực đội ngũ Sales, công suất nhà máy/công nghệ và ngân sách Marketing thực tế.
  - Lượng hóa giá trị cộng hưởng thực tế (Revenue Synergy & Cost Synergy) và trừ đi chi phí tích hợp để tính giá trần trả cho thương vụ.

### Bước 5: Tổng hợp Cờ đỏ (Red Flags) và Thiết kế Kế hoạch 100 ngày sau M&A (PMI)
  - Phân loại các phát hiện thành: Deal-breakers (dừng giao dịch), Price-reducers (giảm giá mua hoặc chuyển sang thanh toán trả chậm Earn-out) và Post-closing actions.
  - Soạn thảo sơ bộ kế hoạch giữ chân nhân sự chủ chốt, khách hàng lớn và tích hợp văn hóa/hệ thống trong 100 ngày đầu sau Closing.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc cộng hưởng ròng: Giá trị tối đa nên trả = Định giá độc lập (Standalone Value) + 50% Giá trị cộng hưởng chắc chắn - Chi phí tích hợp PMI.
- Ngưỡng cảnh báo tập trung khách hàng: Nếu 01 khách hàng chiếm > 25% doanh thu hoặc Top 3 chiếm > 50%, phải áp dụng cơ chế điều chỉnh giá hoặc điều kiện ràng buộc gia hạn hợp đồng.
- Kiểm tra tập trung kinh tế: Bắt buộc rà soát tổng tài sản, tổng doanh thu và thị phần kết hợp theo Nghị định 35/2020/NĐ-CP trước khi ký kết hoàn tất.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chỉ tập trung vào Thẩm định tài chính & pháp lý (FDD/LDD) mà bỏ qua Thẩm định thương mại, dẫn đến mua phải công ty sạch sổ sách nhưng sản phẩm đang lỗi thời.
- [!] Đánh giá quá cao khả năng bán chéo (Cross-sell) và đánh giá quá thấp xung đột văn hóa khi sáp nhập hai đội ngũ.
- [!] Không kiểm tra quyền sở hữu thực sự đối với khách hàng (khách hàng mua vì mối quan hệ cá nhân của chủ cũ hay vì thương hiệu công ty).

### Checklist đầu ra bắt buộc
- [ ] Báo cáo Thẩm định thương mại (CDD Report) độc lập về thị trường, khách hàng và đối thủ.
- [ ] Bảng phân tích chất lượng doanh thu (Cohort Retention, Churn, Concentration Risk).
- [ ] Danh sách Red Flags kèm khuyến nghị điều chỉnh giá mua / cơ cấu Earn-out trong SPA.
- [ ] Kế hoạch Tích hợp sau sáp nhập 100 ngày đầu (PMI Day-1 to Day-100 Plan).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-ma-buyside-commercial-dd.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-ma-buyside-commercial-dd` (Windows) hoặc `~/.gemini/config/plugins/ceo-ma-buyside-commercial-dd` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-ma-buyside-commercial-dd/` vào `.agents/skills/ceo-ma-buyside-commercial-dd` hoặc `.claude/skills/ceo-ma-buyside-commercial-dd`.

### Cấu trúc tệp trong Repository
```text
ceo-ma-buyside-commercial-dd/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-ma-buyside-commercial-dd/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
