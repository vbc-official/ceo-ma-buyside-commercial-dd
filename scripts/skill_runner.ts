import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
