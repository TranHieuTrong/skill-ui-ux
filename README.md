# Bộ Skill UI/UX Global Cho Antigravity (`skill-ui-ux`)

Repo đóng gói sẵn bộ skill UI/UX global cho Antigravity (`/ui-master`, `/ui-ux-pro-max`, `/knowns-ui`, và tùy chọn tách riêng `/baseline-ui`, `/improve-ui`, `/fixing-*` từ `ui-skills`) để clone sang máy mới là cài xong chỉ với 1 lệnh.

---

## 1. Cài nhanh trên máy mới

**Yêu cầu có sẵn trên máy:** Git, Node.js (`npm`/`npx`), và Python 3 (cho `search.py` của `ui-ux-pro-max`).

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
| Cài tách riêng bộ `ui-skills` (`ibelick/ui-skills` → `/baseline-ui`, `/improve-ui`, `/fixing-*`) | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-skills` | `bash ./install.sh ui-skills` |
| Cài nhiều skill cụ thể | `powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target ui-ux-pro-max,knowns-ui` | `bash ./install.sh ui-ux-pro-max knowns-ui` |

> Script tự cài từng skill thành **thư mục độc lập** trong `~/.gemini/config/skills/`, tự patch đường dẫn tuyệt đối theo user của máy mới (và đổi `python3` → `python` trên Windows nếu máy chỉ có lệnh `python`).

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

**3) Chỉ cài bộ `ui-skills` (`ibelick/ui-skills`) dạng tách riêng từng lệnh:**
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

---

## 2. Cấu trúc Repo & Thư mục Global sau khi cài

### Trong repo này
```text
skill-ui-ux/
├── README.md
├── install.ps1                                # Bộ cài / cập nhật cho Windows
├── install.sh                                 # Bộ cài / cập nhật cho macOS/Linux
└── skills/
    └── ui-master/                             # Nguồn skill tổng hợp (/ui-master)
        ├── SKILL.md
        └── references/
            ├── audit-baseline-ui.md           # Luật Tailwind, layout, chống AI slop (ui-skills)
            ├── audit-a11y-motion-seo.md       # Audit Accessibility, Motion Performance, SEO/Metadata
            └── brand-presets.md               # Preset Linear, Stripe, Vercel, Editorial + mẫu DESIGN.md
```

### Sau khi cài (`~/.gemini/config/skills/`)
```text
~/.gemini/config/skills/
├── knowns-ui/                                 # Component kit React 19 + Tailwind v4 (/knowns-ui)
├── ui-master/                                 # Đầu mối điều phối chung (/ui-master)
└── ui-ux-pro-max/                             # Bản gốc nextlevelbuilder + scripts/search.py (/ui-ux-pro-max)
```
*(Nếu chạy thêm `-Target ui-skills`, các folder như `baseline-ui/`, `improve-ui/`, `fixing-accessibility/`, `fixing-metadata/`, `fixing-motion-performance/` sẽ nằm tách riêng ngang hàng trong cùng thư mục này.)*

> **Lưu ý:** Giữ nguyên cả `ui-ux-pro-max` và `knowns-ui` vì vừa gọi riêng được bằng `/ui-ux-pro-max`, `/knowns-ui`, vừa để `ui-master` trỏ sang dùng lại database `search.py` và catalog component (không nhân đôi file nặng).

### Vai trò từng thành phần trong `/ui-master`

| Nguồn | Vai trò | Khi nào được nạp |
|---|---|---|
| **`ui-ux-pro-max`** | Tạo design system (`MASTER.md`), bảng màu, cặp font, UX rules, hướng dẫn theo stack | Khi dựng app/trang mới hoặc chọn hướng thiết kế |
| **`knowns-ui`** | Registry component AI cho React 19 + Tailwind v4 (chat, agent graph, tool-call card, approval card) | Khi build sản phẩm AI bằng React 19 + Tailwind v4 |
| **`ui-skills`** (`baseline-ui`, `improve-ui`, `fixing-*`) | Siết chất lượng Tailwind, sửa Accessibility, tối ưu FPS animation, kiểm tra SEO/Metadata | Khi hoàn thiện hoặc review/sửa UI có sẵn |
| **Brand Presets** (kiểu `uiuxskills.com`) | Bộ token tham chiếu nhanh phong cách Linear, Stripe, Vercel, Editorial + mẫu `DESIGN.md` | Khi cần clone vibe một brand cụ thể hoặc khóa `DESIGN.md` |

---

## 3. Cách dùng hàng ngày

- Gọi gộp tất cả vào 1 chỗ: gõ `/ui-master` ở đầu phiên chat làm UI/UX.
- Gọi bản gốc riêng lẻ tùy ý: `/ui-ux-pro-max` hoặc `/knowns-ui` (và `/baseline-ui`, `/fixing-accessibility`... nếu bạn cài thêm `-Target ui-skills`).
- Các lượt chỉnh sửa tiếp theo trong cùng khung chat: cứ nhắn bình thường, không cần gõ lại lệnh.

### Mẫu prompt copy-paste theo 5 tình huống

1. **Dựng dự án / trang mới + lưu `MASTER.md` (`ui-ux-pro-max`)**
   ```text
   /ui-master tạo design system và lưu MASTER.md cho web SaaS quản lý tài chính, style minimal dark mode, stack Next.js + Tailwind, variance 6, motion 5, density 7, sau đó code trang Dashboard
   ```
   *(3 thanh chỉnh 1–10: `variance` 1 tối giản → 10 phá cách/bento · `motion` 1 tĩnh → 10 GSAP phức tạp · `density` 1 thoáng → 10 đặc kiểu dashboard. Kèm thêm `"cho phép chạy search.py"` nếu muốn agent query trực tiếp database local.)*

2. **Chọn phong cách theo brand & khóa `DESIGN.md`**
   ```text
   /ui-master dùng preset Linear (hoặc Stripe / Vercel / Editorial), tạo file DESIGN.md ở root dự án rồi code màn hình Settings theo đúng token đó
   ```

3. **Dựng AI app bằng React 19 + Tailwind v4 (`knowns-ui`)**
   ```text
   /ui-master kiểm tra setup knowns-ui, dùng các block/component như screen-chat, agent-graph, tool-call-card để dựng giao diện Agent Workspace
   ```
   *(Lệnh CLI trong dự án khi cần tự chạy: `npx knowns-ui@latest init -y`, `npx knowns-ui@latest view <ten>`, `npx knowns-ui@latest add <ten...> -y`.)*

4. **Review & sửa lỗi UI / Animation / Accessibility / SEO (Audit Mode)**
   ```text
   /ui-master kiểm tra toàn bộ file <duong-dan-file> theo baseline-ui, accessibility, motion performance và metadata SEO; liệt kê lỗi cụ thể và sửa trực tiếp
   ```

5. **Gọi bản gốc `ui-ux-pro-max` hoặc `knowns-ui` độc lập**
   - Chỉ gọi `ui-ux-pro-max` nguyên bản: `/ui-ux-pro-max <yêu cầu>`
   - Chỉ gọi `knowns-ui` nguyên bản: `/knowns-ui <yêu cầu>`

---

## 4. Cập nhật & mở rộng skill sau này

- **Cập nhật cả bộ skill về bản mới nhất:** kéo repo mới nhất (`git pull`) rồi chạy lại `.\install.ps1` (hoặc `./install.sh`).
- **Cập nhật 1 skill lẻ:** truyền `-Target <ten-skill>` (ví dụ `.\install.ps1 -Target ui-ux-pro-max` hoặc `-Target ui-master`).
- **Cài brand lẻ theo từng dự án (như `uiuxskills.com`):** đặt file brand đó vào `<thu-muc-du-an>/.agents/skills/<ten-brand>/SKILL.md` để không làm phình danh sách skill global.
- **Tự viết skill riêng:** tạo folder mới chứa `SKILL.md` theo khung tối thiểu:
  ```markdown
  ---
  name: ten-skill
  description: Mô tả ngắn skill này làm gì và khi nào agent cần kích hoạt.
  ---

  # Tên skill
  (Quy trình từng bước, rule bắt buộc, ví dụ chuẩn)
  ```

---

## 5. Tối ưu model & token trong Antigravity

- **Model mặc định nên chọn:** **`Orchestrator (Gemini 4 Neon High)`** — tự phân việc lập plan/suy luận cho Neon và đẩy phần sửa file/chạy lệnh sang Hydrogen trong cùng context (hiệu năng gần ngang Carbon nhưng tiết kiệm trung bình ~24% quota và nhanh hơn ~19%).
- **Khi nào đổi model:**
  - **`Gemini 4 Carbon`:** bug khoai, debug sâu, kiến trúc nhiều tầng cần suy luận tối đa.
  - **`Gemini 4 Hydrogen`:** sửa nhỏ, tác vụ lặp lại nhiều, tiết kiệm quota tối đa.
- **Tiết kiệm token với Skill vs MCP:**
  - Skill global dùng **progressive disclosure**: bình thường chỉ nạp `name` + `description`, khi gọi `/ui-master` (hoặc `/ui-ux-pro-max`) mới đọc đúng file cần dùng.
  - Không nên gắn MCP server global (`knowns-ui`, `ui-skills`) vào `~/.gemini/config/mcp_config.json` nếu không dùng React liên tục, vì MCP luôn bơm danh sách tool vào mọi phiên chat.
- **Xem danh sách skill đã cài trong Antigravity IDE:** bấm icon mở sidebar (`◧`) ở góc trên bên **trái** khung chat (cạnh nút kính lúp) → **Customizations** → **Skills & Rules**.

---

## 6. Lưu ý trên Windows

- **Lệnh Python:** `install.ps1` tự động đổi `python3 ` sang `python ` trong `ui-ux-pro-max/SKILL.md` nếu máy chỉ có lệnh `python`.
- **Quyền chạy terminal:** nếu rule cá nhân của bạn đang chặn agent tự chạy lệnh terminal, hãy thêm câu `"cho phép chạy search.py"` vào prompt khi muốn agent tra cứu trực tiếp database của `ui-ux-pro-max`.
- **Cấu hình MCP stdio (nếu sau này bật trong `~/.gemini/config/mcp_config.json`):** dùng `"command": "npx.cmd"` thay vì `"npx"` để Windows spawn đúng tiến trình.
