# Bộ Skill UI/UX Global Cho Antigravity (`skill-ui-ux`)

Kho cài đặt và hướng dẫn sử dụng bộ skill UI/UX global cho **Google Antigravity** (dùng chung cho mọi dự án trên máy). Bạn có thể gọi gộp qua `/ui-master` hoặc gọi tách riêng từng skill (`/ui-ux-pro-max`, `/knowns-ui`, `/baseline-ui`, `/fixing-*`) tùy nhu cầu.

### Bảng chọn nhanh: Khi nào dùng skill nào?

| Lệnh gọi | Nguồn | Dùng khi nào |
|---|---|---|
| **`/ui-master`** | Skill điều phối tổng hợp | Muốn **1 lệnh lo tất cả**: tự chọn thiết kế (`ui-ux-pro-max`), lắp component (`knowns-ui`), áp preset brand (`Linear/Stripe/Vercel`), hoặc audit lỗi (`ui-skills`). |
| **`/ui-ux-pro-max`** | `nextlevelbuilder/ui-ux-pro-max-skill` (nguyên bản) | Muốn dựng **design system từ đầu** (`MASTER.md`), tra database local (style, bảng màu, cặp font, chart, GSAP, UX rules) cho mọi tech stack. |
| **`/knowns-ui`** | `knowns-ui.com` | Muốn dựng **sản phẩm AI bằng React 19 + Tailwind v4** dùng component có sẵn (chat, agent graph, tool-call card, approval card, settings, app-shell). |
| **`/baseline-ui`**, **`/improve-ui`**, **`/fixing-*`** | `ibelick/ui-skills` | Muốn **soi & sửa lỗi code có sẵn**: chuẩn hóa Tailwind, sửa Accessibility, tối ưu FPS animation, sửa SEO/Metadata. *(Đã tích hợp sẵn trong `/ui-master`, hoặc cài tách riêng nếu thích gọi lẻ.)* |
| **Brand Presets (`DESIGN.md`)** | Hướng `uiuxskills.com` | Muốn **khóa giao diện theo vibe 1 brand** cụ thể (`Linear`, `Stripe`, `Vercel`, `Editorial`) cho toàn bộ repo. |

---

## 1. Cài đặt trên máy mới

**Yêu cầu có sẵn trên máy:** Git, Node.js (`npm`/`npx`), và Python 3 (dùng cho script `search.py` của `ui-ux-pro-max`).

### A. Cài cả bộ 3 skill tách riêng (`ui-ux-pro-max`, `knowns-ui`, `ui-master`)

- **Windows (PowerShell):**
  ```powershell
  git clone <url-repo-cua-ban>
  cd skill-ui-ux
  powershell -ExecutionPolicy Bypass -File .\install.ps1
  ```
- **macOS / Linux:**
  ```bash
  git clone <url-repo-cua-ban>
  cd skill-ui-ux
  bash ./install.sh
  ```

### B. Cài tách riêng từng skill (chọn đúng cái bạn cần)

| Mục tiêu | Windows (PowerShell) | macOS / Linux |
|---|---|---|
| Chỉ cài `ui-ux-pro-max` | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-ux-pro-max` | `bash ./install.sh ui-ux-pro-max` |
| Chỉ cài `knowns-ui` | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target knowns-ui` | `bash ./install.sh knowns-ui` |
| Chỉ cài `ui-master` | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-master` | `bash ./install.sh ui-master` |
| Cài tách riêng bộ `ui-skills` (`/baseline-ui`, `/improve-ui`, `/fixing-*`) | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-skills` | `bash ./install.sh ui-skills` |
| Cài nhiều skill cùng lúc | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-ux-pro-max,knowns-ui` | `bash ./install.sh ui-ux-pro-max knowns-ui` |

> Script tự cài từng skill thành **thư mục độc lập** trong `~/.gemini/config/skills/`, tự patch đường dẫn tuyệt đối theo tài khoản máy mới (và tự đổi `python3` → `python` trên Windows nếu máy chỉ có lệnh `python`).

<details>
<summary>Lệnh PowerShell chạy lẻ trực tiếp (không cần dùng install.ps1)</summary>

**1) Chỉ cài `ui-ux-pro-max`:**
```powershell
npm install -g ui-ux-pro-max-cli
$tmp = "$env:TEMP\uipro-install"; New-Item -ItemType Directory -Force -Path $tmp | Out-Null
Push-Location $tmp; uipro init --ai antigravity; Pop-Location
$src = if (Test-Path "$tmp\.agents\skills\ui-ux-pro-max") { "$tmp\.agents\skills\ui-ux-pro-max" } else { "$tmp\.agent\skills\ui-ux-pro-max" }
$dst = "$HOME\.gemini\config\skills\ui-ux-pro-max"
New-Item -ItemType Directory -Force -Path "$HOME\.gemini\config\skills" | Out-Null
if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
Copy-Item -Recurse -Force $src $dst
$absPath = ($dst -replace '\\', '/')
(Get-Content "$dst\SKILL.md" -Raw) -replace '\.agents?/skills/ui-ux-pro-max', $absPath | Set-Content "$dst\SKILL.md" -NoNewline
Remove-Item -Recurse -Force $tmp
```

**2) Chỉ cài `knowns-ui`:**
```powershell
$tmp = "$env:TEMP\knowns-ui-install"; New-Item -ItemType Directory -Force -Path $tmp | Out-Null
Push-Location $tmp; npx -y knowns-ui@latest skill; Pop-Location
$skillFile = Get-ChildItem -Path $tmp -Recurse -Filter "SKILL.md" -Force | Select-Object -First 1
$dst = "$HOME\.gemini\config\skills\knowns-ui"
New-Item -ItemType Directory -Force -Path "$HOME\.gemini\config\skills" | Out-Null
if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
Copy-Item -Recurse -Force $skillFile.Directory.FullName $dst
Remove-Item -Recurse -Force $tmp
```

**3) Chỉ cài tách riêng bộ `ui-skills` (`ibelick/ui-skills`):**
```powershell
$tmp = "$env:TEMP\ui-skills"; if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
git clone --depth 1 https://github.com/ibelick/ui-skills.git $tmp
$dstRoot = "$HOME\.gemini\config\skills"; New-Item -ItemType Directory -Force -Path $dstRoot | Out-Null
Get-ChildItem -Path $tmp -Recurse -Filter "SKILL.md" -Force |
    Where-Object { $_.FullName -notmatch '[\\/](\.git|node_modules)[\\/]' } |
    ForEach-Object {
        $target = Join-Path $dstRoot $_.Directory.Name
        if (Test-Path $target) { Remove-Item -Recurse -Force $target }
        Copy-Item -Recurse -Force $_.Directory.FullName $target
    }
Remove-Item -Recurse -Force $tmp
```

</details>

### C. Kiểm tra đã nhận skill trong Antigravity IDE
1. Mở khung chat Agent bên phải → bấm icon mở sidebar (`◧`) ở góc trên bên **trái** khung chat (ngay cạnh kính lúp).
2. Vào mục **Customizations** → **Skills & Rules**.
3. Thấy các skill gắn nhãn **`Global`** (`/ui-master`, `/ui-ux-pro-max`, `/knowns-ui`...) hiện lên là dùng được cho mọi repo.

---

## 2. Hướng dẫn sử dụng chi tiết từng skill

> **Mẹo chung:** Chỉ cần gõ `/<ten-skill>` **1 lần ở đầu phiên chat**. Các lượt chỉnh sửa tiếp theo trong cùng khung chat, cứ nhắn bình thường mà không cần gõ lại lệnh.

---

### 2.1. `/ui-master` — Đầu mối tổng hợp (1 lệnh cho mọi việc UI/UX)

**Cơ chế hoạt động:** `/ui-master` hoạt động như bộ điều phối thông minh theo chuẩn *progressive disclosure* — chỉ đọc đúng phần kiến thức bạn cần cho yêu cầu hiện tại (không nạp toàn bộ để tiết kiệm token):
- Cần thiết kế mới / bảng màu / font → tự gọi sang `ui-ux-pro-max`.
- Cần vibe theo brand (`Linear`, `Stripe`, `Vercel`, `Editorial`) hoặc tạo `DESIGN.md` → mở `references/brand-presets.md`.
- Cần dựng app AI bằng React 19 + Tailwind v4 → tự gọi sang `knowns-ui`.
- Cần audit/fix code UI → mở `references/audit-baseline-ui.md` hoặc `references/audit-a11y-motion-seo.md`.

**Mẫu prompt dùng ngay:**
```text
# 1. Dựng dự án mới từ đầu (tạo design system + code luôn)
/ui-master tạo design system và lưu MASTER.md cho web SaaS quản lý chi tiêu, style minimal dark mode, stack Next.js + Tailwind, sau đó code trang Dashboard

# 2. Dựng theo vibe brand có sẵn
/ui-master dùng preset Linear, khóa DESIGN.md cho dự án này rồi code màn hình Settings

# 3. Dựng AI App bằng React 19 + Tailwind v4
/ui-master kiểm tra setup knowns-ui và dựng màn hình Agent Chat kèm tool-call card

# 4. Audit & sửa toàn diện giao diện có sẵn
/ui-master review file src/app/page.tsx theo baseline-ui, accessibility, motion performance và SEO metadata rồi sửa trực tiếp
```

---

### 2.2. `/ui-ux-pro-max` — Thiết kế & tra cứu database local (bản gốc `nextlevelbuilder`)

Giữ nguyên 100% bản gốc để bạn gọi độc lập bất cứ lúc nào.

**Bên trong có sẵn:** 79 styles (50 active), 192 bảng màu & reasoning theo ngành, 74 cặp font, 119 UX guidelines, 105 icon patterns, 17 GSAP presets, 25 loại biểu đồ và best practices cho 22 tech stacks.

#### 3 thanh điều chỉnh (Design Dials, thang `1–10`)

| Thanh chỉnh | Thấp (`1–3`) | Vừa (`4–7`) | Cao (`8–10`) |
|---|---|---|---|
| **`variance`** | Tối giản, căn giữa | Hiện đại, cân bằng | Phá cách, bất đối xứng (Bento, Brutalism) |
| **`motion`** | Micro-interaction nhẹ | Scroll / stagger vừa phải | Choreography GSAP phức tạp |
| **`density`** | Thoáng, nhiều khoảng trắng (landing page) | Tiêu chuẩn | Mật độ cao, gọn thông tin (dashboard/ops) |

#### Lưu thiết kế để dùng xuyên suốt nhiều trang (`MASTER.md`)
- Khi bắt đầu dự án, bảo agent chạy `--persist` để sinh `design-system/<project-slug>/MASTER.md`.
- Trang nào cần chỉnh riêng (ví dụ Dashboard hoặc Checkout), bảo tạo override ở `design-system/<project-slug>/pages/<page-name>.md`. Những phiên chat sau chỉ cần nhắc đọc lại `MASTER.md` là mọi màn hình đồng bộ màu/font 100%.

**Mẫu prompt dùng ngay:**
```text
# 1. Tạo Design System + lưu MASTER.md
/ui-ux-pro-max cho phép chạy search.py để tạo design system và lưu MASTER.md cho app đặt lịch phòng khám, variance 4, motion 5, density 5, stack Next.js + Tailwind

# 2. Chỉ hỏi phối màu & cặp font cho ngành cụ thể
/ui-ux-pro-max cho phép chạy search.py gợi ý bảng màu và cặp font cho landing page fintech, dark mode

# 3. Thêm trang mới bám sát MASTER.md cũ
/ui-ux-pro-max đọc design-system/my-app/MASTER.md và tạo page override cho trang Pricing, sau đó code giao diện

# 4. Tư vấn biểu đồ & animation GSAP
/ui-ux-pro-max gợi ý loại chart cho dashboard theo dõi server real-time và snippet GSAP reveal mượt
```
*(Lưu ý: nếu rule cá nhân của bạn đang chặn agent tự chạy lệnh terminal, luôn kèm cụm `"cho phép chạy search.py"` khi muốn agent tra thẳng database Python local.)*

---

### 2.3. `/knowns-ui` — Component Kit React 19 + Tailwind v4 cho sản phẩm AI

Dùng khi bạn build sản phẩm AI (chatbot, agent dashboard, luồng duyệt thao tác, màn hình settings, marketing page) trên nền **React 19 + Tailwind CSS v4**. Component được cài thẳng mã nguồn vào `components/ui/knowns/` và `lib/knowns/` (giống mô hình shadcn).

**Các lệnh CLI chính của `knowns-ui` trong dự án:**
- Khởi tạo registry trong repo React: `npx knowns-ui@latest init -y`
- Xem danh sách / tìm component: `npx knowns-ui@latest list` hoặc `npx knowns-ui@latest search <tu-khoa>`
- Xem API & ví dụ của 1 component trước khi lắp: `npx knowns-ui@latest view <ten-component>`
- Cài component hoặc block vào repo: `npx knowns-ui@latest add app-shell screen-chat tool-call-card -y`

**Nguyên tắc quan trọng của skill này:**
- Không sửa trực tiếp các file đã cài trong `components/ui/knowns/` trừ khi bạn yêu cầu rõ — thay vào đó hãy bọc ngoài hoặc truyền props/`className`.
- Đổi màu chủ đạo qua shadcn tokens và biến `--kn-accent`, không hard-code mã màu lung tung.
- Các item Pro cần biến `KNOWNS_LICENSE_KEY` trong `.env.local` (item Free không cần key).

**Mẫu prompt dùng ngay:**
```text
# 1. Khởi tạo & dựng khung app AI hoàn chỉnh
/knowns-ui kiểm tra components.json, init registry nếu thiếu rồi dùng block app-shell và screen-chat dựng giao diện chat AI

# 2. Lắp thêm component cho luồng Agent
/knowns-ui tìm và cài component hiển thị luồng agent (agent-graph), thẻ gọi tool (tool-call-card) và thẻ xin duyệt (approval-card) rồi ghép vào trang Workspace
```

---

### 2.4. Bộ `ui-skills` (`ibelick/ui-skills`) — Audit & tối ưu code sau khi làm xong

Bạn có thể dùng bộ này **trực tiếp qua `/ui-master`** (đã tích hợp sẵn) hoặc **cài tách riêng** bằng `-Target ui-skills` để gọi từng lệnh nhỏ:

| Skill tách riêng | Chức năng chính |
|---|---|
| **`/baseline-ui`** | Bắt buộc dùng `h-dvh` thay `h-screen`, `text-balance`/`text-pretty`/`tabular-nums`, không trộn nhiều thư viện primitive (Radix/Base UI/React Aria) trên 1 màn hình, chống UI slop, micro-interaction `<= 200ms`. |
| **`/improve-ui`** | Soi code màn hình hiện tại, giữ nguyên bản sắc/màu gốc và chỉ ra từng lỗi layout/visual kèm bản vá tối thiểu. |
| **`/fixing-accessibility`** | Sửa thẻ ngữ nghĩa (`<button>` thay `<div onClick>`), thêm `aria-label` cho nút chỉ có icon, khóa focus & `Escape` cho modal, gắn `aria-live` cho stream AI, kiểm tra tương phản WCAG AA. |
| **`/fixing-motion-performance`** | Cấm animate các thuộc tính gây layout thrashing (`width`, `height`, `top`, `left`), ép chỉ dùng `transform`/`opacity`/`clip-path`, tối ưu `will-change` và hỗ trợ `prefers-reduced-motion`. |
| **`/fixing-metadata`** | Kiểm tra và bổ sung `<title>`, `<meta description>`, `canonical`, Open Graph (`og:*`), Twitter Card, favicon, `robots` và JSON-LD structured data. |

**Mẫu prompt dùng ngay:**
```text
# Nếu dùng gộp qua /ui-master:
/ui-master audit file src/components/PricingModal.tsx về baseline-ui, accessibility và motion performance, liệt kê lỗi từng dòng rồi sửa luôn

# Nếu đã cài tách riêng (-Target ui-skills):
/fixing-accessibility src/components/Sidebar.tsx
/fixing-motion-performance src/components/HeroAnimation.tsx
/fixing-metadata src/app/layout.tsx
```

---

### 2.5. Brand Presets & `DESIGN.md` (hướng `uiuxskills.com`)

**4 preset tích hợp sẵn trong `/ui-master`** (`skills/ui-master/references/brand-presets.md`):
- **Linear:** nền tối chính xác (`#0B0C0E` / `#121316`), viền hairline `1px`, font chặt, điểm nhấn tím indigo `#5E6AD2`, hợp dev tools / AI workspace.
- **Stripe:** nền sáng sạch (`#FFFFFF` / `#F6F9FC`), chữ slate `#0A2540`, accent `#635BFF`, khoảng trắng thoáng, hợp SaaS / fintech / dashboard.
- **Vercel:** tối giản đen/trắng tuyệt đối (`#000000` / `#FFFFFF`), `Geist Sans + Geist Mono`, chia khối bằng đường kẻ mảnh, hợp docs / cloud UI.
- **Editorial / Apple-Clean:** tương phản mạnh giữa heading lớn và body, nhiều khoảng thở, ít widget dày đặc, hợp trang giới thiệu sản phẩm.

**Khi muốn lấy 1 brand khác từ `uiuxskills.com`:**
- Không nên nhồi hàng chục brand vào Global (dễ nặng danh sách và đá style với `ui-ux-pro-max`).
- Hãy tải file hướng dẫn của brand đó về **đặt riêng vào từng dự án**:
  ```text
  <thu-muc-du-an>\.agents\skills\<ten-brand>\SKILL.md
  ```

**Mẫu prompt khóa `DESIGN.md` cho repo:**
```text
/ui-master dựa theo preset Vercel (hoặc Linear/Stripe/Editorial), tạo file DESIGN.md ở thư mục gốc dự án để cố định bảng màu, font, radius và spacing trước khi code
```

---

## 3. Quy trình làm UI chuẩn từ đầu đến cuối (3 bước)

1. **Bước 1 — Chốt hệ thống thiết kế:**
   Gọi `/ui-master` (hoặc `/ui-ux-pro-max`) tạo `MASTER.md` hoặc `DESIGN.md` cho dự án trước khi viết component.
2. **Bước 2 — Code giao diện / Lắp component:**
   - Dự án React 19 + Tailwind v4 làm app AI → dùng thêm `/knowns-ui` để lấy block/component chuẩn.
   - Dự án stack khác → để `/ui-master` hoặc `/ui-ux-pro-max` bám `MASTER.md` và viết code theo stack đó.
3. **Bước 3 — Audit trước khi chốt:**
   Chạy lại `/ui-master` (hoặc `/baseline-ui`, `/fixing-accessibility`, `/fixing-motion-performance`, `/fixing-metadata`) trên các file vừa viết để vá lỗi responsive, animation giật, thiếu ARIA và thiếu SEO tags.

---

## 4. Cấu trúc thư mục, Cập nhật & Tự viết skill riêng

### Cấu trúc trong repo (`skill-ui-ux/`)
```text
skill-ui-ux/
├── README.md
├── install.ps1                                # Bộ cài / cập nhật cho Windows
├── install.sh                                 # Bộ cài / cập nhật cho macOS/Linux
└── skills/
    └── ui-master/                             # Nguồn skill tổng hợp (/ui-master)
        ├── SKILL.md
        └── references/
            ├── audit-baseline-ui.md           # Luật Tailwind, layout, chống AI slop
            ├── audit-a11y-motion-seo.md       # Audit Accessibility, Motion Performance, SEO
            └── brand-presets.md               # Preset Linear, Stripe, Vercel, Editorial + mẫu DESIGN.md
```

### Cấu trúc sau khi cài (`~/.gemini/config/skills/`)
```text
~/.gemini/config/skills/
├── knowns-ui/                                 # /knowns-ui
├── ui-master/                                 # /ui-master
└── ui-ux-pro-max/                             # /ui-ux-pro-max (bản gốc + scripts/search.py)
```
> **Lưu ý:** Không xóa `ui-ux-pro-max/` và `knowns-ui/` vì vừa dùng để gọi lệnh riêng, vừa là nơi `ui-master/` trỏ sang để lấy data.

### Cập nhật skill sau này
- Kéo bản mới của repo: `git pull` rồi chạy lại `powershell -ExecutionPolicy Bypass -File .\install.ps1` (hoặc `bash ./install.sh`).
- Chỉ cập nhật 1 skill cụ thể: truyền `-Target <ten-skill>` (ví dụ `.\install.ps1 -Target ui-master` hoặc `-Target ui-ux-pro-max`).

### Tự tạo thêm skill cá nhân
Tạo thư mục `~/.gemini/config/skills/<ten-skill>/SKILL.md` theo mẫu tối thiểu:
```markdown
---
name: ten-skill
description: Mô tả ngắn skill này làm gì và khi nào agent cần kích hoạt.
---

# Tên skill
(Quy trình từng bước, rule bắt buộc, ví dụ chuẩn)
```

---

## 5. Tối ưu Model, Token & Lưu ý Windows

- **Model khuyên dùng mặc định:** **`Orchestrator (Gemini 4 Neon High)`** — tự dùng Neon cho lập kế hoạch/suy luận khó và chuyển khâu sửa file/chạy lệnh sang Hydrogen trong cùng context (tiết kiệm trung bình ~24% quota, nhanh hơn ~19% so với chạy model nặng xuyên suốt).
- **Khi cần đổi model:**
  - **`Gemini 4 Carbon`:** debug sâu, bài toán kiến trúc phức tạp.
  - **`Gemini 4 Hydrogen`:** sửa nhỏ, tác vụ lặp lại nhiều.
- **Skill vs MCP (tiết kiệm token):**
  - Skill global chỉ nạp `name` + `description` vào hệ thống và chỉ đọc nội dung chi tiết khi bạn kích hoạt — không gây tốn token ở các dự án backend/non-UI.
  - Không nên gắn thêm MCP server global (như `knowns-ui` MCP hay `ui-skills` MCP) vào `~/.gemini/config/mcp_config.json` trừ khi bạn làm React liên tục, vì MCP sẽ bơm schema tool vào mọi phiên chat.
- **Lưu ý Windows:**
  - `install.ps1` tự động đổi `python3 ` → `python ` trong `ui-ux-pro-max/SKILL.md` nếu máy chỉ có lệnh `python`.
  - Nếu rule cá nhân chặn agent tự chạy terminal, hãy thêm `"cho phép chạy search.py"` vào prompt khi gọi `/ui-ux-pro-max` hoặc `/ui-master`.
  - Nếu tự cấu hình MCP stdio trong `~/.gemini/config/mcp_config.json`, nhớ dùng `"command": "npx.cmd"` thay vì `"npx"`.
