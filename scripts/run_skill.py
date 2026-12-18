#!/usr/bin/env python3
"""Python runner and input validator for ceo-ma-buyside-commercial-dd."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "489",
  "slug": "ceo-ma-buyside-commercial-dd",
  "title": "Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp",
  "description": "Hướng dẫn CEO bên mua thực hiện Thẩm định thương mại (CDD) trước khi xuống tiền M&A: kiểm chứng quy mô thị trường thực, chất lượng doanh thu, độ trung thành khách hàng, năng lực cạnh tranh và kế hoạch tích hợp sau sáp nhập (PMI).",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Dữ liệu bán hàng chi tiết (Cohort & SKU)",
      "detail": "Doanh thu theo từng khách hàng, từng sản phẩm/khu vực trong 24-36 tháng gần nhất."
    },
    {
      "field": "Bản kế hoạch kinh doanh của bên bán",
      "detail": "Dự báo tăng trưởng doanh thu, giá bán và giả định thị trường của mục tiêu M&A."
    },
    {
      "field": "Danh sách khách hàng & Đối tác lớn",
      "detail": "Top 10-20 khách hàng chiếm tỷ trọng doanh thu cao nhất (phục vụ phỏng vấn kiểm chứng)."
    },
    {
      "field": "Luận điểm cộng hưởng (Synergy Thesis)",
      "detail": "Lý do chiến lược bên mua muốn thâu tóm (bán chéo sản phẩm, gom thị phần, tiết kiệm chi phí)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm chứng quy mô thị trường (TAM/SAM/SOM) và Động lực ngành",
      "actions": [
        "Độc lập kiểm tra tốc độ tăng trưởng thực tế của phân khúc thị trường mà công ty mục tiêu đang phục vụ (không tin nguyên văn số liệu trong Pitch Deck của bên bán).",
        "Đánh giá rủi ro thay đổi công nghệ, quy định pháp lý hoặc hành vi tiêu dùng có thể làm thu hẹp thị trường trong 3-5 năm tới."
      ]
    },
    {
      "stepTitle": "Phân tích chất lượng doanh thu (Quality of Revenue) và Độ tập trung",
      "actions": [
        "Phân tách doanh thu định kỳ (Recurring) và doanh thu một lần (One-off); kiểm tra xem doanh thu gần đây có bị 'bơm' bằng cách bán hạ giá hoặc nới lỏng công nợ trước khi bán công ty không.",
        "Tính tỷ lệ tập trung khách hàng (Top 5/Top 10 khách hàng) và mức độ rủi ro nếu các khách hàng này rời bỏ sau khi đổi chủ."
      ]
    },
    {
      "stepTitle": "Phỏng vấn khách hàng, đối thủ và cựu nhân sự (Expert & Customer Calls)",
      "actions": [
        "Thực hiện phỏng vấn ẩn danh hoặc chính thức (với sự đồng ý của bên bán ở giai đoạn phù hợp) các khách hàng hiện hữu và khách hàng đã rời bỏ để đo mức độ hài lòng (NPS) và lý do thực sự chọn mua.",
        "So sánh năng lực sản phẩm, giá cả và uy tín thương hiệu của công ty mục tiêu với 3 đối thủ sát sườn nhất."
      ]
    },
    {
      "stepTitle": "Kiểm tra tính khả thi của Kế hoạch kinh doanh và Giá trị cộng hưởng (Synergy)",
      "actions": [
        "Đối chiếu giả định tăng trưởng của bên bán với năng lực đội ngũ Sales, công suất nhà máy/công nghệ và ngân sách Marketing thực tế.",
        "Lượng hóa giá trị cộng hưởng thực tế (Revenue Synergy & Cost Synergy) và trừ đi chi phí tích hợp để tính giá trần trả cho thương vụ."
      ]
    },
    {
      "stepTitle": "Tổng hợp Cờ đỏ (Red Flags) và Thiết kế Kế hoạch 100 ngày sau M&A (PMI)",
      "actions": [
        "Phân loại các phát hiện thành: Deal-breakers (dừng giao dịch), Price-reducers (giảm giá mua hoặc chuyển sang thanh toán trả chậm Earn-out) và Post-closing actions.",
        "Soạn thảo sơ bộ kế hoạch giữ chân nhân sự chủ chốt, khách hàng lớn và tích hợp văn hóa/hệ thống trong 100 ngày đầu sau Closing."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc cộng hưởng ròng: Giá trị tối đa nên trả = Định giá độc lập (Standalone Value) + 50% Giá trị cộng hưởng chắc chắn - Chi phí tích hợp PMI.",
    "Ngưỡng cảnh báo tập trung khách hàng: Nếu 01 khách hàng chiếm > 25% doanh thu hoặc Top 3 chiếm > 50%, phải áp dụng cơ chế điều chỉnh giá hoặc điều kiện ràng buộc gia hạn hợp đồng.",
    "Kiểm tra tập trung kinh tế: Bắt buộc rà soát tổng tài sản, tổng doanh thu và thị phần kết hợp theo Nghị định 35/2020/NĐ-CP trước khi ký kết hoàn tất."
  ],
  "pitfalls": [
    "Chỉ tập trung vào Thẩm định tài chính & pháp lý (FDD/LDD) mà bỏ qua Thẩm định thương mại, dẫn đến mua phải công ty sạch sổ sách nhưng sản phẩm đang lỗi thời.",
    "Đánh giá quá cao khả năng bán chéo (Cross-sell) và đánh giá quá thấp xung đột văn hóa khi sáp nhập hai đội ngũ.",
    "Không kiểm tra quyền sở hữu thực sự đối với khách hàng (khách hàng mua vì mối quan hệ cá nhân của chủ cũ hay vì thương hiệu công ty)."
  ],
  "checklist": [
    "Báo cáo Thẩm định thương mại (CDD Report) độc lập về thị trường, khách hàng và đối thủ.",
    "Bảng phân tích chất lượng doanh thu (Cohort Retention, Churn, Concentration Risk).",
    "Danh sách Red Flags kèm khuyến nghị điều chỉnh giá mua / cơ cấu Earn-out trong SPA.",
    "Kế hoạch Tích hợp sau sáp nhập 100 ngày đầu (PMI Day-1 to Day-100 Plan)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
