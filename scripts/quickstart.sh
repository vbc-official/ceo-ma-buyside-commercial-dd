#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="489"
SKILL_SLUG="ceo-ma-buyside-commercial-dd"
REPO_URL="https://github.com/vbc-official/ceo-ma-buyside-commercial-dd.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Dữ liệu bán hàng chi tiết (Cohort & SKU)" "Doanh thu theo từng khách hàng, từng sản phẩm/khu vực trong 24-36 tháng gần nhất."
  printf '  - %s: %s\n' "Bản kế hoạch kinh doanh của bên bán" "Dự báo tăng trưởng doanh thu, giá bán và giả định thị trường của mục tiêu M&A."
  printf '  - %s: %s\n' "Danh sách khách hàng & Đối tác lớn" "Top 10-20 khách hàng chiếm tỷ trọng doanh thu cao nhất (phục vụ phỏng vấn kiểm chứng)."
  printf '  - %s: %s\n' "Luận điểm cộng hưởng (Synergy Thesis)" "Lý do chiến lược bên mua muốn thâu tóm (bán chéo sản phẩm, gom thị phần, tiết kiệm chi phí)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo Thẩm định thương mại (CDD Report) độc lập về thị trường, khách hàng và đối thủ."
  printf '%s\n' "2. [ ] Bảng phân tích chất lượng doanh thu (Cohort Retention, Churn, Concentration Risk)."
  printf '%s\n' "3. [ ] Danh sách Red Flags kèm khuyến nghị điều chỉnh giá mua / cơ cấu Earn-out trong SPA."
  printf '%s\n' "4. [ ] Kế hoạch Tích hợp sau sáp nhập 100 ngày đầu (PMI Day-1 to Day-100 Plan)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm chứng quy mô thị trường (TAM/SAM/SOM) và Động lực ngành"
  printf '   - %s\n' "Độc lập kiểm tra tốc độ tăng trưởng thực tế của phân khúc thị trường mà công ty mục tiêu đang phục vụ (không tin nguyên văn số liệu trong Pitch Deck của bên bán)."
  printf '   - %s\n' "Đánh giá rủi ro thay đổi công nghệ, quy định pháp lý hoặc hành vi tiêu dùng có thể làm thu hẹp thị trường trong 3-5 năm tới."
  printf '%s\n' "2. Phân tích chất lượng doanh thu (Quality of Revenue) và Độ tập trung"
  printf '   - %s\n' "Phân tách doanh thu định kỳ (Recurring) và doanh thu một lần (One-off); kiểm tra xem doanh thu gần đây có bị 'bơm' bằng cách bán hạ giá hoặc nới lỏng công nợ trước khi bán công ty không."
  printf '   - %s\n' "Tính tỷ lệ tập trung khách hàng (Top 5/Top 10 khách hàng) và mức độ rủi ro nếu các khách hàng này rời bỏ sau khi đổi chủ."
  printf '%s\n' "3. Phỏng vấn khách hàng, đối thủ và cựu nhân sự (Expert & Customer Calls)"
  printf '   - %s\n' "Thực hiện phỏng vấn ẩn danh hoặc chính thức (với sự đồng ý của bên bán ở giai đoạn phù hợp) các khách hàng hiện hữu và khách hàng đã rời bỏ để đo mức độ hài lòng (NPS) và lý do thực sự chọn mua."
  printf '   - %s\n' "So sánh năng lực sản phẩm, giá cả và uy tín thương hiệu của công ty mục tiêu với 3 đối thủ sát sườn nhất."
  printf '%s\n' "4. Kiểm tra tính khả thi của Kế hoạch kinh doanh và Giá trị cộng hưởng (Synergy)"
  printf '   - %s\n' "Đối chiếu giả định tăng trưởng của bên bán với năng lực đội ngũ Sales, công suất nhà máy/công nghệ và ngân sách Marketing thực tế."
  printf '   - %s\n' "Lượng hóa giá trị cộng hưởng thực tế (Revenue Synergy & Cost Synergy) và trừ đi chi phí tích hợp để tính giá trần trả cho thương vụ."
  printf '%s\n' "5. Tổng hợp Cờ đỏ (Red Flags) và Thiết kế Kế hoạch 100 ngày sau M&A (PMI)"
  printf '   - %s\n' "Phân loại các phát hiện thành: Deal-breakers (dừng giao dịch), Price-reducers (giảm giá mua hoặc chuyển sang thanh toán trả chậm Earn-out) và Post-closing actions."
  printf '   - %s\n' "Soạn thảo sơ bộ kế hoạch giữ chân nhân sự chủ chốt, khách hàng lớn và tích hợp văn hóa/hệ thống trong 100 ngày đầu sau Closing."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc cộng hưởng ròng: Giá trị tối đa nên trả = Định giá độc lập (Standalone Value) + 50% Giá trị cộng hưởng chắc chắn - Chi phí tích hợp PMI."
  printf '  * %s\n' "Ngưỡng cảnh báo tập trung khách hàng: Nếu 01 khách hàng chiếm > 25% doanh thu hoặc Top 3 chiếm > 50%, phải áp dụng cơ chế điều chỉnh giá hoặc điều kiện ràng buộc gia hạn hợp đồng."
  printf '  * %s\n' "Kiểm tra tập trung kinh tế: Bắt buộc rà soát tổng tài sản, tổng doanh thu và thị phần kết hợp theo Nghị định 35/2020/NĐ-CP trước khi ký kết hoàn tất."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
