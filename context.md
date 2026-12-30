# CONTEXT & MASTER PLAN: WARRIOR ENERGY DRINK 3D INTERACTIVE LANDING PAGE

> **Tài liệu Ngữ cảnh & Kế hoạch Thiết kế Tổng thể (`context.md`)**
> Dự án thiết kế và phát triển Landing Page trải nghiệm 3D tương tác cho thương hiệu **Nước tăng lực Warrior (TCP Việt Nam)**, trọng tâm là **mô hình lon nước 3D xoay 360 độ** theo thời gian thực và **cơ chế tương tác vật lý bật nắp lon (Interactive Pull-Tab Opening)** kết hợp hệ sinh thái 4 hương vị & 4 linh vật Cyber-Mascot.

---

## 1. Tổng quan Dự án & Định vị Thương hiệu

### 1.1. Bối cảnh Thương hiệu (Brand Background)
- **Thương hiệu:** **WARRIOR** – Nước tăng lực có ga thuộc tập đoàn **T.C. Pharmaceutical Industries (TCP Group / TCP Việt Nam)**.
- **Giá trị cốt lõi sản phẩm:** Kết hợp hương vị trái cây tươi mát, lớp ga sảng khoái nhẹ dễ uống cùng tổ hợp năng lượng **Vitamin B3, B6, B12**, **Caffeine**, **Taurine** và chiết xuất **Nhân sâm**, giúp bừng tỉnh tức thì, duy trì sự tập trung và xua tan mệt mỏi.
- **Nhóm khách hàng mục tiêu (Target Audience):** Thế hệ **Gen Z & Alpha trẻ** (học sinh, sinh viên, game thủ Esports, content creators, cộng đồng streetwear và người yêu vận động).
- **Thông điệp chủ đạo (Big Idea & Tagline):**
  - Tiếng Việt: **"BẬT NẮP CHIẾN BINH – BÙNG NỔ NĂNG LƯỢNG 360°"**
  - Tiếng Anh (Sub-tagline phong cách Cyber/Gaming): **"POP THE TAB. AWAKEN YOUR ALTER WARRIOR."**

### 1.2. Mục tiêu Trải nghiệm của Landing Page
1. **Product-as-a-Hero (Sản phẩm là tâm điểm):** Biến chiếc lon nhôm Warrior 325ml thành một vật thể 3D sống động có độ chân thực vật lý cao (vỏ nhôm xước ánh kim, lớp sơn bóng, hạt sương lạnh đọng trên thành lon), cho phép người dùng tự tay **kéo xoay 360°** để khám phá toàn bộ thiết kế bao bì và thông tin dinh dưỡng.
2. **Micro-Interaction Gây Nghiện (Sensory "Pop-the-Tab" Moment):** Mô phỏng trọn vẹn khoảnh khắc **cạy và bật khóa nắp lon** bằng cả thị giác (khoen nhôm nâng lên, miệng lon bung mở, luồng khí lạnh CO₂ & bọt ga phát sáng phun trào) lẫn thính giác (âm thanh *"Krrr-TSSSHHH — Fzzzz!"* chân thực), từ đó kích hoạt trạng thái "Bùng nổ năng lượng" trên toàn trang.
3. **Cá nhân hóa theo Cá tính (Flavor × Alter-Ego Mascot):** Kết nối mỗi hương vị nước uống với một linh vật chiến binh đường phố (**Cyber-Streetwear Mascot**), truyền tải tinh thần sưu tầm và chọn "bản ngã chiến binh" phù hợp với tâm trạng người dùng.

---

## 2. Kiểm kê & Ánh xạ Tài nguyên Hiện có trong Workspace (`d:\AICUOIKY`)

Qua khảo sát thư mục gốc `d:\AICUOIKY`, dự án hiện có **04 tài nguyên hình ảnh gốc** đóng vai trò cực kỳ quan trọng cho thiết kế sản phẩm, nhân vật và định hướng UI/UX:

### 2.1. Danh mục Tài nguyên Gốc (Asset Inventory)

| Tên File | Độ phân giải | Dung lượng | Phân loại | Mô tả Chi tiết & Vai trò trong Dự án |
| :--- | :---: | :---: | :--- | :--- |
| `Gemini_Generated_Image_fe03eed0cc6329d3.png` | `2688 × 1512` (16:9) | ~6.25 MB | **Product Key Visual / Texture Source** | Hình render 4 lon nhôm Warrior 325ml xếp ngang (từ trái qua phải: **Vị Đào**, **Vị Nho**, **Vị Kiwi**, **Vị Việt Quất**). Thiết kế họa tiết sọc chéo tốc độ, dải bạc kim loại ở giữa, logo mũ chiến binh song kiếm và dòng chữ `VITAMIN B3, B6, B12`. Dùng làm nguồn trích xuất/tái dựng **UV Texture 360°** bọc lên model 3D. |
| `mascot_4_vi.png` | `2688 × 1512` (16:9) | ~6.83 MB | **Character / Mascot Sheet** | Bộ 4 linh vật 3D Vinyl phong cách Cyber-Streetwear mặc áo hoodie sừng đầu lâu, kính trượt tuyết neon, huy hiệu vàng `WARRIOR` trên mũ, khăn quàng pixel phát sáng và huy hiệu trái cây trên ngực áo. Dùng cho khu vực **"Biệt Đội Chiến Binh"** và hiệu ứng triệu hồi khi bật nắp lon. |
| `2aOboRLazgqZYhzjLoYiDESYVYz49Cag0Y05EBQe.jpg` | `736 × 1307` | ~340 KB | **UI Reference #1 (`GLITCHKIDS`)** | Tham chiếu ngôn ngữ thiết kế **Dark Cyber-Collectible / Neo-Brutalist**: nền đen tuyền, đường kẻ khung lưới trắng sắc nét, ký hiệu `////` và `*`, thẻ nhân vật vát chéo 4 cột (*MEET THE CREW*), khu vực xoay/tùy biến 3D (*MAKE IT YOURS*) và nút CTA bo tròn màu neon nổi bật. |
| `2aOboRLazh5WNkkA7vZUpeJJnMwYNikfZQoZyXYm.jpg` | `735 × 475` | ~56.8 KB | **UI Reference #2 (`FizzzyPop`)** | Tham chiếu bố cục **3D Beverage Hero Stage**: cột trái đặt tiêu đề lớn + mô tả hương vị + nút CTA; chính giữa là sản phẩm nghiêng nổi bật trên nền hào quang tỏa tròn (Radial Aura Glow); cột phải là **thanh chọn hương vị dạng hình tròn xếp dọc** (Vertical Flavor Orbs). |

### 2.2. Ma trận Ánh xạ Hương vị × Linh vật × Thứ tự Cắt ảnh (Flavor-Mascot Mapping)

> **Lưu ý kỹ thuật quan trọng:** Thứ tự xếp ngang từ trái sang phải của 4 lon nước trong `Gemini_Generated_Image_fe03eed0cc6329d3.png` **KHÁC** với thứ tự 4 linh vật trong `mascot_4_vi.png` (Vị Đào và Vị Kiwi đổi chỗ ở vị trí số 1 và số 3). Khi cắt ảnh (`crop`) hoặc nạp state vào code, bắt buộc tuân thủ bảng ánh xạ chuẩn dưới đây:

| Mã ID (`flavorId`) | Tên Hương Vị | Vị trí trong ảnh Lon (`fe03...png`) | Vị trí trong ảnh Mascot (`mascot_4_vi.png`) | Linh vật Đại diện (Alter-Ego Mascot) | Hồ sơ Hương vị & Cá tính Chiến binh |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `peach` | **Warrior Vị Đào** | **Ô 1 / 4** (Trái ngoài cùng: `0%–25%`) | **Ô 3 / 4** (`50%–75%`) | **Blaze Bunny** (Thỏ Chiến Binh Hồng Đỏ – tai dài viền neon) | Ngọt thơm hương đào chín mọng kết hợp ga lạnh bùng nổ; đại diện cho **Tốc độ & Sự bứt phá** (Speed & Rush). |
| `grape` | **Warrior Vị Nho** | **Ô 2 / 4** (`25%–50%`) | **Ô 2 / 4** (`25%–50%`) | **Volt Bear** (Gấu Chiến Binh Tím Điện – mắt tím phát quang) | Hương nho tím đậm đà, hậu vị ngọt thanh sảng khoái; đại diện cho **Sức mạnh & Bản lĩnh** (Power & Might). |
| `kiwi` | **Warrior Vị Kiwi** | **Ô 3 / 4** (`50%–75%`) | **Ô 1 / 4** (Trái ngoài cùng: `0%–25%`) | **Venom Wolf** (Sói Chiến Binh Xanh Kiwi – kính lục bảo neon) | Chua ngọt thanh mát từ kiwi tươi, cực kỳ giải khát; đại diện cho **Phản xạ & Độ nhạy bén** (Agility & Focus). |
| `blueberry` | **Warrior Vị Việt Quất** | **Ô 4 / 4** (Phải ngoài cùng: `75%–100%`) | **Ô 4 / 4** (Phải ngoài cùng: `75%–100%`) | **Frost Lynx** (Mèo Linh Miêu Xanh Lam – khuyên tai điện tử) | Hương việt quất mát lạnh sâu, tỉnh táo tức thì; đại diện cho **Trí tuệ & Sự điềm tĩnh** (Coolness & Precision). |

---

## 3. Định hướng Hệ thống Thiết kế Giao diện (Visual Design System)

Thiết kế là sự giao thoa chiến lược (**Hybrid Design Direction**) giữa 2 tài liệu tham chiếu trong thư mục:
- Lấy **bố cục trưng bày đồ uống 3D trung tâm, hiệu ứng vầng sáng Radial Glow đổi màu theo vị và bộ chuyển đổi vị dọc bên phải** từ `FizzzyPop`.
- Kết hợp **tinh thần Cyber-Gaming nền tối, hệ khung viền kỹ thuật sắc sảo (`1px` grid, dấu cắt chéo `////`, góc ngắm `[ ]`), typography đậm bản lĩnh và dàn thẻ Mascot vát chéo** từ `GLITCHKIDS` — hoàn toàn ăn khớp với họa tiết sọc chéo trên vỏ lon Warrior và tạo hình của 4 Mascot.

### 3.1. Bảng Mã Màu Hệ thống (Color Tokens)

#### A. Màu Nền & Khung Giao diện Chung (Global Base Tokens)
- `--bg-void`: `#08080C` (Đen vũ trụ sâu, làm nổi bật ánh kim loại của lon 3D và ánh sáng neon)
- `--bg-surface`: `#11121A` (Nền thẻ Card / HUD Panel, kết hợp `backdrop-filter: blur(16px)`)
- `--border-grid`: `rgba(255, 255, 255, 0.16)` (Đường viền khung kỹ thuật kiểu Neo-Brutalist Cyber)
- `--text-primary`: `#F8F9FA` (Trắng sắc nét cho tiêu đề)
- `--text-secondary`: `#A1A6B8` (Xám bạc nhôm cho nội dung mô tả)
- `--metal-silver`: `#D8DCE6` (Bạc kim loại đồng bộ với dải giữa vỏ lon nhôm)

#### B. Màu Động Theo Hương Vị (Dynamic Flavor Theme Tokens)

| Token | Vị Đào (`peach`) | Vị Nho (`grape`) | Vị Kiwi (`kiwi`) | Vị Việt Quất (`blueberry`) |
| :--- | :---: | :---: | :---: | :---: |
| `--flavor-primary` | `#EA3866` | `#7B2CBF` | `#69B31E` | `#0077C8` |
| `--flavor-neon` (Glow/Particles) | `#FF6B93` | `#B565FF` | `#9EF01A` | `#2EC4FF` |
| `--flavor-deep` (Gradient Shadow) | `#8A1233` | `#3C096C` | `#2F5E06` | `#003566` |
| `--flavor-cta-text` | `#FFFFFF` | `#FFFFFF` | `#08080C` | `#FFFFFF` |

### 3.2. Hệ thống Chữ (Typography) — Hỗ trợ Tiếng Việt Chuẩn
- **Display / Headline Font:** `Anton` hoặc `Oswald` / `Chakra Petch` (In hoa, nét dày, độ nén cao, tạo cảm giác mạnh mẽ như chữ `WARRIOR` trên thân lon và tiêu đề `BUILD YOUR ALTER EGO` trong moodboard).
- **Body / UI Font:** `Be Vietnam Pro` hoặc `Plus Jakarta Sans` (Hiện đại, dễ đọc ở kích thước nhỏ, hiển thị dấu tiếng Việt cân đối).
- **HUD / Tech Specs Font:** `JetBrains Mono` hoặc `Space Mono` (Dùng cho chỉ số đánh số `01 / 02 / 03`, dung tích `325ML`, hàm lượng `VITAMIN B3 • B6 • B12`, góc xoay `360°`, chỉ số FPS/Energy).

### 3.3. Họa tiết Nhận diện Đặc trưng (Graphic Motifs)
- **Diagonal Speed Stripes (`////`):** Tái sử dụng họa tiết các dải sọc chéo bo tròn trên vỏ lon Warrior làm pattern trang trí góc khung, thanh tiến trình nạp năng lượng và hiệu ứng chuyển cảnh.
- **Corner Reticles & Asterisk (`*` / `[ ]`):** Khung ngắm 4 góc quanh sân khấu 3D để gợi ý vùng tương tác kéo xoay 360°.

---

## 4. Cấu trúc Trang & Kịch bản Trải nghiệm Chi tiết (Sitemap & Wireframe Plan)

```mermaid
flowchart TD
    A["1. Sticky Cyber-HUD Navbar"] --> B["2. Hero 3D Stage (Xoay Lon 360° + Bộ Đổi 4 Vị)"]
    B --> C["3. Interactive Pop-The-Tab Zone (Tương Tác Bật Nắp Lon & Bung Ga)"]
    C --> D["4. Meet The Warrior Crew (4 Thẻ Nghiêng Cyber-Mascot)"]
    D --> E["5. 360° Can Anatomy & Energy Formula (Giải Phẫu Lon & Vitamin B3-B6-B12)"]
    E --> F["6. Combo CTA Banner & Footer (Đặt Mua Đa Kênh TCPVN)"]
```

### Section 1: Top Neo-Brutalist Cyber Header (`GLITCHKIDS` Bar)
- Thanh Header nền đen `#050507` đóng khung viền trắng `1.5px` sắc nét đúng chuẩn ảnh mẫu `GLITCHKIDS`:
  - **Trái:** **`WARRIOR *`** (Dấu `*` màu xanh chanh neon `#D4FF33` xoay nhẹ).
  - **Phải (Ngăn cách bằng vạch dọc `|`):** `FLAVORS` | `CREW` | `CUSTOMIZE` | Công tắc **`🔊 SFX: ON/OFF`** & chỉ báo `ENERGY`.

### Section 2: Framed Vibrant Hero Stage (`BUILD YOUR ALTER WARRIOR *` × `ThreeUI Holo Can 3D`)
- Khung Hero chữ nhật lớn đổi màu nền rực rỡ theo hương vị đang chọn (Tím Violet / Hồng Đào / Xanh Kiwi / Xanh Việt Quất), có 4 dấu ngoặc góc `⌜ ⌝ ⌞ ⌟`, sọc chéo `////`, vòng quỹ đạo elip mảnh, quả cầu lưới wireframe và dấu cộng `+`:
  - **Nửa Trái (Typography & CTA chuẩn `GLITCHKIDS`):**
    - Nhãn khung viền mảnh: `[ NƯỚC TĂNG LỰC CÓ GA • 325ML ]` + `////`
    - Đại tự xếp tầng siêu đậm màu đen/trắng tương phản cao: **`AWAKEN / YOUR / ALTER / WARRIOR *`** (kèm phụ đề hương vị & Vitamin B3, B6, B12).
    - Cụm nút viên thuốc màu Neon Lime `#D4FF33` viền đen bóng đổ cứng: **`⚡ BẬT NẮP LON NGAY →`** (kích hoạt mở khóa nắp lon & bung ga) + hàng chọn nhanh 4 vị.
  - **Nửa Phải (Sân khấu WebGL 3D `WarriorHoloCan` chuẩn `threeui.com/hero/dark-souls-holo-card/ashen-one`):**
    - Nhúng trực tiếp `/landing-pages/warrior-holo-can.html` (Three.js `r180` + Custom GLSL Holographic Foil + 3-pass `EffectComposer` + lon 3D đặt độc lập chính giữa sân khấu không kèm Mascot bên cạnh, không có nút nổi `[O]`/`[F]` che phía trên model).
    - **Cơ chế xoay chuẩn ThreeUI Ashen One & Sấm Sét Khi Bật Nắp:**
      - *Rê chuột (Hover):* Lon nghiêng mượt theo con trỏ, trượt dải ánh nhũ cầu vồng Holographic trên sọc chéo & viền khiên Warrior.
      - *Kéo ngang (Horizontal Drag):* Xoay **360° bền bỉ có quán tính** (giữ nguyên góc sau khi thả chuột, không tự giật về 0°), xem trọn mặt trước và mặt sau Bảng Dinh Dưỡng.
      - *Kéo dọc (Vertical Drag):* Nghiêng dọc bền bỉ giới hạn an toàn **`±28°`** để soi rõ mặt nắp nhôm mà không bị lật ngược lon.
      - *Mở nắp & Phóng Sấm Sét Theo Vị (`Click/Kéo khoen nắp`, nút CTA trang chủ hoặc phím `O` / `Space`):* Nâng khoen đòn bẩy `+38°`, ấn gập miệng lon `-58°`, nổ âm thanh *"Krrr-TSSSHHH + Electric Zap!"* kèm **hệ thống tia sấm sét 3D phân nhánh (`3D Fractal Ribbon Lightning`) phóng ra từ miệng lon & quấn quanh thân lon theo đúng màu điện từ của từng hương vị** (Tím Nho · Hồng Đỏ Đào · Xanh Điện Kiwi · Lam Sét Việt Quất), kết hợp luồng khói lạnh CO₂ & tia bọt ga Neon.
      - *Lật nhanh `180°` (`Double-click` hoặc phím `F`)*, *Zoom (`Wheel`)*, *Phím mũi tên*, *`R` Reset* và dòng nhắc `.hint` tự ẩn tinh tế sau lần tương tác đầu tiên.

### Section 3: `"MEET THE CREW *"` — Biệt Đội 4 Chiến Binh Hương Vị & Hiệu Ứng Phun Soda Toàn Màn Hình
- Thanh tiêu đề đóng khung viền trắng trên-dưới: **`MEET THE CREW *`** `──────` `////` `□□□`.
- **4 khung thẻ hình bình hành vát chéo (`skewX(-6deg)`)** xếp ngang đúng tỷ lệ ảnh mẫu `GLITCHKIDS`:
  1. **VENOM · KIWI →** (Mặc định hiển thị **Lon Nước Warrior Vị Kiwi**; khi **di chuột vào** mượt mà hiện ra **Poster Warrior Vị Kiwi & Chiến binh Venom Wolf `kiwi_hover_poster.jpg`**).
  2. **VOLT · NHO →** (*Volt Bear* trên nền Tím Điện).
  3. **BLAZE · ĐÀO →** (*Blaze Bunny* trên nền Hồng Đỏ Đào).
  4. **FROST · VIỆT QUẤT →** (*Frost Lynx* trên nền Xanh Lam).
- **Tương tác Click Phun Soda Toàn Màn Hình:** Khi nhấn vào thẻ/poster trong `MEET THE CREW`, hệ thống kích hoạt **màn phun nước & bọt ga soda tràn ngập 100% màn hình (`Full-Screen Carbonated Soda Geyser & Foam Wipe`)** mang đúng bảng màu hương vị của mascot đó, đồng bộ đổi vị cho model lon 3D và sau khi màn bọt soda tan hết sẽ tự động đưa người dùng trở lại ngay **sân khấu xoay model 3D lon nước 360 độ** (`#hero-stage`).

### Section 4: `"Made to energize / MAKE IT YOURS"` — Tuỳ Biến & Giải Phẫu Lon 360°
- Chữ viết tay nghiêng màu xanh neon *`Made to energize`* gạch chân cong + `///// *`, bên dưới là tiêu đề đậm **`MAKE IT YOURS`**.
- **Cột Trái (360° Turnaround Preview & Orbit Arrows):** Bộ 3 góc nhìn minh họa / điều khiển góc xoay trực quan bao quanh bởi **2 mũi tên vòng cung 360° trên-dưới** đúng như ảnh mẫu (`Mặt Trước 0°` • `Đỉnh Nắp Mở` • `Mặt Sau B3-B6-B12 180°`).
- **Cột Phải (Bảng điều khiển 3 dòng `01 / 02 / 03` có số viền rỗng):**
  - **`01 FLAVOR` (Hương vị):** 4 ô vuông bo góc chọn màu vị (`Đào`, `Nho`, `Kiwi`, `Việt Quất`).
  - **`02 FINISH` (Chất liệu vỏ GLSL):** 3 ô swatch chất liệu (`HOLO FOIL` ánh kim đa sắc | `FROST ICE` sương đá đọng giọt | `RAW CHROME` nhôm gương).
  - **`03 ACTION` (Trạng thái lon):** 3 ô biểu tượng tương tác (`[🔒] ĐÓNG KÍN` | `[⚡] BẬT NẮP SỦI GA` | `[🔄] LẬT 180° DINH DƯỠNG`) điều khiển trực tiếp model 3D!

### Section 5: `"READY TO UNLEASH?"` Centrifugal Can-Focus Banner & Minimal Cyber Footer
- Khung Banner bo viền góc `⌜ ⌝ ⌞ ⌟` sử dụng **ảnh nền nghệ thuật hiệu ứng xoáy ly tâm (`unleash_centrifugal_banner.jpg`)** tập trung tiêu điểm sắc nét vào **Lon Nước Warrior** (đã lược bỏ logo rời góc trái và không chứa chữ thừa), kết hợp tiêu đề **`READY TO / UNLEASH?`** cùng nút Neon Lime **`SĂN NGAY COMBO 4 VỊ →`** nổi bật bên trái.
- Thanh Footer viền trắng tối giản: **`WARRIOR *`** bên trái | `360° STUDIO` | `TCP VIETNAM STORE` | `4 ALTER CREW` bên phải.

---

## 5. Đặc tả Kỹ thuật Chuyên sâu: Hệ thống 3D & Tương tác Vật lý

### 5.1. Kiến trúc Phân cấp Model 3D Lon Nước (3D Mesh & Rig Hierarchy)

Để vừa xoay được 360° mượt mà vừa diễn hoạt được cơ chế đòn bẩy khi mở nắp lon mà không bị biến dạng lưới, mô hình 3D lon nhôm (`Procedural Three.js Geometry` kết hợp `GLTF/GLB` tùy chỉnh) được tổ chức theo cây phân cấp chuẩn sau:

```mermaid
graph TD
    Root["CanRigGroup (Xoay 360° Y-axis & Nghiêng Idle Float)"]
    Root --> Body["CanBodyMesh (Thân lon trụ vát cổ - Bọc UV Texture 4 Vị + Droplet Normal Map)"]
    Root --> Rims["CanChimeRims (Viền gờ nhôm cuốn đỉnh & đáy vòm lõm - Brushed Aluminum PBR)"]
    Root --> Lid["CanLidDeck (Mặt nắp nhôm phẳng có rãnh khía âm bản)"]
    Lid --> Cavity["InnerOrificeVoid (Lỗ tối bên trong miệng lon - MeshBasicMaterial #030305)"]
    Lid --> Rivet["CenterRivetMesh (Đinh tán cố định ở tâm nắp)"]
    Lid --> TabPivot["PullTabPivot (Tâm xoay đặt tại Đinh tán Rivet)"]
    TabPivot --> PullTab["PullTabMesh (Khoen giật nhôm có lỗ xỏ ngón tay & mũi đòn bẩy)"]
    Lid --> SealPivot["MouthSealPivot (Tâm xoay bản lề đặt ở mép trong miếng chắn miệng lon)"]
    SealPivot --> SealFlap["MouthSealFlap (Miếng nhôm hình oval bị ấn gập xuống khi mở)"]
    Lid --> Emitter["FizzParticleOrigin (Điểm phát khói CO2 & hạt bọt ga sủi)"]
```

#### Giải pháp Tạo Dựng Geometry & UV Texture 360° từ Tài nguyên Có sẵn:
1. **Hình khối 3D (Geometry):**
   - Có thể dựng trực tiếp bằng **Procedural Parametric Geometry trong Three.js** (`LatheGeometry` cho biên dạng cong chuẩn xác của lon 325ml từ đáy vòm -> thân trụ -> cổ thuôn -> gờ miệng lon; `ExtrudeGeometry` với bo cạnh `bevel` cho khoen giật `PullTab` và miếng chắn `MouthSealFlap`) **HOẶC** xuất file `.glb` nén Draco từ Blender với đúng tên Node như sơ đồ trên.
   - *Ưu điểm của Procedural Geometry / Hybrid GLB:* Đảm bảo 100% có tách rời `PullTabPivot` và `MouthSealPivot` để code hiệu ứng mở nắp chính xác tuyệt đối, không phụ thuộc vào model tải sẵn vốn thường gộp cứng nắp lon thành một khối tĩnh.
2. **Xử lý Bọc Texture 360° (`2048 × 1024` Cylindrical Wrap) cho 4 Hương vị:**
   - Mặt trước (`0° -> 180°`): Trích xuất thiết kế chuẩn từ `Gemini_Generated_Image_fe03eed0cc6329d3.png` (hoặc tái tạo Vector/Canvas sắc nét ở độ phân giải 2K dựa trên đúng mẫu sọc chéo, logo mũ chiến binh, font `WARRIOR`, nhãn `VỊ ĐÀO / NHO / KIWI / VIỆT QUẤT`).
   - Mặt sau (`180° -> 360°`): Thiết kế nối liền mạch dải bạc kim loại và họa tiết sọc chéo ra phía sau, bổ sung **Bảng Thông tin Dinh dưỡng (Nutrition Facts: Năng lượng, Vitamin B3, B6, B12, Taurine, Caffeine)**, biểu tượng nhôm tái chế, dung tích `325ml`, mã vạch và thông tin **TCP Việt Nam**. Nhờ đó khi người dùng xoay lon đủ 360°, mặt sau hiển thị chân thực như lon thật ngoài đời!
3. **Custom GLSL Holographic Foil & Vật liệu PBR (Kế thừa từ Skill `warrior-holo-can-3d`):**
   - *Vỏ nhôm đỉnh, đáy & khoen nắp:* `MeshPhysicalMaterial` với `metalness: 0.94`, `roughness: 0.18`, `envMapIntensity: 1.4` kết hợp ánh sáng môi trường `RoomEnvironment` (Three.js `r180` `PMREMGenerator`).
   - *Thân lon Holographic Metallic Foil (Custom GLSL Shader):* Thay vì vật liệu phẳng thông thường, thân lon ứng dụng **Custom GLSL Layered Holographic Foil + Condensation Shader**:
     - Lớp 1: UV Texture `2048 × 1024` sắc nét của 4 vị Warrior.
     - Lớp 2: **Holographic Iridescent Foil Mask** (hiệu ứng ánh kim cầu vồng/neon đa sắc trượt động theo góc nhìn camera và vị trí con trỏ chuột trên các dải sọc chéo tốc độ, dải bạc giữa thân và viền khiên logo Warrior).
     - Lớp 3: **Anisotropic Brushed Aluminum & Condensation Micro-Droplets** (vân nhôm xước ngang vi mô + hạt sương lạnh 3D lấp lánh tùy chỉnh theo `uIceLevel`).
4. **Pipeline Hậu kỳ 3 Lớp (`EffectComposer` 3-Pass Pipeline):**
   - `RenderPass` (khung cảnh HDR 3D lon nước + bệ năng lượng + tàn lửa/bọt ga trôi nổi) → `UnrealBloomPass` (phát sáng chọn lọc trên sọc neon, ánh kim viền lon và tia ga khi bật nắp) → `FinishPass` (Custom GLSL chỉnh màu theo `variant`, vignette viền tối và hạt film micro-grain chống bệt màu).

---

### 5.2. Cơ chế Xoay Model 3D 360° & Chuẩn Tương Tác Xúc Giác (Tactile Controls Contract)

Áp dụng đầy đủ bộ tương tác xúc giác từ skill **`.agents/skills/warrior-holo-can-3d/SKILL.md`**:
1. **Pointer-Reactive Tilt & Holographic Lighting:** Khi di chuyển chuột trên vùng sân khấu, lon nghiêng nhẹ tinh tế theo con trỏ, đồng thời nguồn sáng Key/Rim Light và lớp nhũ **GLSL Holographic Foil** trượt ánh kim theo thời gian thực.
2. **Tactile Drag-to-Rotate 360° Quán tính:** Kéo chuột hoặc vuốt ngang để xoay lon **360° không giới hạn** với quán tính mượt (`damping`), giúp đọc trọn vẹn cả nhãn trước lẫn bảng thành phần dinh dưỡng mặt sau.
3. **Hệ Phím Tắt & Thao Tác Chuột Đầy Đủ:**
   - **`Double-click thân lon` hoặc phím `F`:** Lật nhanh `180°` mượt mà giữa Mặt Trước (Logo Hương Vị) ↔ Mặt Sau (Bảng Dinh Dưỡng Vitamin B3-B6-B12).
   - **`Click / Kéo khoen nắp` hoặc phím `O` / `Space`:** Kích hoạt cơ chế vật lý **Bật Nắp Lon (`Pop-the-Tab`)**.
   - **`Con lăn chuột (Wheel)`:** Thu phóng mượt (giới hạn an toàn) để soi cận cảnh giọt sương lạnh và khớp đinh tán nắp lon.
   - **`Phím Mũi tên (← → ↑ ↓)`:** Tinh chỉnh góc xoay 360° và góc nghiêng nhìn đỉnh nắp.
   - **`Phím 1 / 2 / 3 / 4` (hoặc Click 4 Orb vị):** Thực hiện cú xoay **`360° Spin-Swap`** đổi tức thì giữa 4 `variant`: `"peach"` (Đào), `"grape"` (Nho), `"kiwi"` (Kiwi), `"blueberry"` (Việt Quất).
   - **`Phím R`:** Reset toàn bộ góc xoay, độ thu phóng, góc nghiêng và đóng mới lại nắp lon.
4. **Tương thích Thiết bị Cảm ứng & Trợ năng:**
   - Phân tách vector vuốt trên Mobile (vuốt ngang xoay lon 360°, vuốt dọc cuộn trang tự nhiên); tự động giảm chuyển động rung/xoay tự động khi trình duyệt bật `prefers-reduced-motion: reduce`; tạm dừng vòng lặp render khi ẩn tab (`visibilitychange`).

---

### 5.3. Cơ chế Tương tác Mở Nắp Lon (Interactive Can-Tab Opening State Machine)

```mermaid
stateDiagram-v2
    [*] --> SEALED: Khởi tạo lon đóng kín
    SEALED --> TAB_HOVER: Rê chuột lên nắp lon / Bấm "Bật nắp ngay"
    TAB_HOVER --> SEALED: Rời chuột (chưa kéo)
    TAB_HOVER --> TAB_PULLING: Nhấn giữ & kéo lên (hoặc Click trực tiếp vào khoen)
    TAB_PULLING --> SEALED: Thả tay sớm khi góc nâng < 18° (Đàn hồi về 0°)
    TAB_PULLING --> POP_RUPTURE: Góc nâng đạt ngưỡng >= 35° (Hoặc hoàn tất Click)
    POP_RUPTURE --> OPEN_FIZZING: Nắp gập vào trong + Phun khói CO2, Bọt ga & Âm thanh SFX
    OPEN_FIZZING --> SEALED: Người dùng bấm "Đóng nắp / Thử lại" hoặc Đổi lon mới
```

#### Diễn hoạt Vật lý & Đa Giác Quan theo Từng Giai đoạn (Multi-Stage Choreography):

1. **Giai đoạn 0 – Gợi ý & Đưa Camera vào Vị trí (`TAB_HOVER` / Focus Mode):**
   - `THREE.Raycaster` phát hiện con trỏ đi vào vùng `PullTabMesh`. Khoen nhôm sáng viền nhẹ (`emissive`), con trỏ đổi sang `pointer / grab`.
   - Nếu người dùng nhấn nút *"⚡ Bật Nắp Lon Ngay"*, camera tự động bay mượt (`GSAP` trong `0.8s`) tới góc nhìn cận cảnh đỉnh lon (`Top-Three-Quarter Close-up`), nghiêng đỉnh lon hướng về phía màn hình để thao tác kéo khoen trực quan nhất.

2. **Giai đoạn 1 – Cạy Đòn Bẩy Khoen Nhôm (`TAB_PULLING` – `0.0s -> 0.28s`):**
   - Hỗ trợ **cả 2 thao tác**:
     - *Kéo trực tiếp (Drag-to-Pop):* Khoảng cách kéo chuột lên trên `Δy` ánh xạ trực tiếp vào góc xoay đòn bẩy `PullTabPivot.rotation.x` từ `0°` đến `38°` disertai lực cản nhẹ. Nếu thả tay trước ngưỡng `18°`, khoen đàn hồi nảy nhẹ về `0°`.
     - *Nhấn một chạm (One-Click Pop):* Click trực tiếp vào khoen nắp sẽ kích hoạt chuỗi timeline tự động hoàn chỉnh để đảm bảo người dùng dùng chuột/điện thoại đều mở được dễ dàng.
   - Phát âm thanh kim loại rạn nhẹ (*metallic micro-strain*).

3. **Giai đoạn 2 – Phá Khóa Nắp & Bung Miệng Lon (`POP_RUPTURE` – `0.28s -> 0.45s`):**
   - Ngay khi `PullTabPivot` vượt ngưỡng `35°–38°`:
     - Mũi trước của khoen ấn mạnh xuống miếng chắn miệng lon: `MouthSealPivot.rotation.x` xoay gập nhanh vào bên trong lòng lon góc `-58°` (`back.out(1.4)`), để lộ hoàn toàn hốc tối `InnerOrificeVoid` bên dưới!
     - Thân lon giật nhẹ (`Micro-recoil` theo trục Y `-0.03` đơn vị rồi nảy lại) và camera rung cực nhẹ trong `120ms` tạo cảm giác lực bật cơ học chân thật.
     - Khoen giật `PullTabPivot` hạ nhẹ một nửa từ `38°` về góc nghỉ tự nhiên `16°` (hoặc giữ góc mở tùy chọn).

4. **Giai đoạn 3 – Bùng Nổ Ga Lạnh, Âm Thanh & Triệu Hồi Mascot (`OPEN_FIZZING` – `0.45s+`):**
   - **Hiệu ứng Hạt 3D (3D Particle VFX tại `FizzParticleOrigin`):**
     - *Lớp 1 – Khói lạnh CO₂ (Vapor Mist):* 25–40 sprite bán trong suốt bay lượn chậm lên trên và tan dần trong `2.2s`.
     - *Lớp 2 – Tia Bọt Ga Sủi (Carbonated Fizz Droplets):* `InstancedMesh` gồm 80–120 hạt cầu siêu nhỏ bắn vọt lên theo hình nón từ miệng lon với trọng lực rơi nhẹ, mang sắc sáng Neon của hương vị hiện tại (`--flavor-neon`).
     - *Lớp 3 – Vòng Sóng Xung Kích (Energy Shockwave Ring):* Một vòng sáng tròn lan tỏa ngang từ miệng lon ra toàn bộ sân khấu Hero.
   - **Âm thanh Web Audio API (Procedural / Sampled SFX):**
     - Tổ hợp âm thanh 3 lớp đồng bộ chính xác từng mili-giây: `0.10s` tiếng cạy nhôm (*Click-Creak*) → `0.30s` tiếng xì áp suất ga đặc trưng (*Crisp Pop & Hiss*) → `0.45s–3.0s` tiếng bọt ga sủi lăn tăn (*Effervescent Fizz Loop* giảm dần âm lượng).
   - **Phản hồi Haptic & Đồng bộ Giao diện:**
     - Gọi `navigator.vibrate([25, 40, 60])` trên thiết bị Android hỗ trợ rung.
     - HUD năng lượng trên trang nhảy vọt lên **`100% WARRIOR MODE`**, mở khóa hiệu ứng xuất hiện của **Cyber-Mascot** tương ứng phía sau/bên cạnh lon nước!

---

## 6. Kiến trúc Công nghệ, Cấu trúc Thư mục & Tối ưu Hiệu năng (Theo Chuẩn Skill `warrior-holo-can-3d`)

### 6.1. Kiến trúc Runtime & Host Boundary (`Full HTML + Three.js r180 + Custom GLSL + React Host`)
Dự án tuân thủ nghiêm ngặt kiến trúc đã chuẩn hóa trong Workspace Skill **`.agents/skills/warrior-holo-can-3d/SKILL.md`** và **`AGENTS.md`**:
- **3D Scene Runtime Độc lập (`/landing-pages/warrior-holo-can.html`):**
  - Tài liệu Full HTML hoàn chỉnh sử dụng **`<script type="importmap">`** ghim cứng phiên bản **Three.js `r180`** (`https://cdn.jsdelivr.net/npm/three@0.180.0/`) cùng các addon `EffectComposer`, `RenderPass`, `UnrealBloomPass`, `ShaderPass`, `RoomEnvironment`.
  - Chứa trọn bộ **Custom GLSL Shaders** (Holographic Metallic Foil + Brushed Aluminum + Condensation Micro-Droplets + Finish Color-Grade Pass), mô hình 3D lon nước có khớp Rig nắp mở, hạt bọt ga/tàn lửa năng lượng (`Fizz & Embers`) và âm thanh tổng hợp `Web Audio API`.
- **Landing Page Host (`Vite + React + TypeScript + Tailwind CSS` — hoặc chạy trực tiếp Full HTML):**
  - Component **`src/effects/warrior-holo-can/WarriorHoloCan.tsx`** được **lazy-load**, nhúng `/landing-pages/warrior-holo-can.html` qua một khung `<iframe>` kiểm soát kích thước (`effect-frame`) mà không kéo mã nguồn scene 3D nặng vào bundle JS chính của ứng dụng.
  - Giao tiếp 2 chiều mượt mà qua `window.postMessage` & tham số `variant="peach" | "grape" | "kiwi" | "blueberry"`: đổi vị không cần tải lại iframe, đồng bộ sự kiện `WARRIOR_CAN_OPENED` ra ngoài để kích hoạt HUD `100% OVERDRIVE` và triệu hồi **Cyber-Mascot** trên giao diện trang chủ.

### 6.2. Cấu trúc Thư mục Chuẩn của Dự án

```text
d:\AICUOIKY\
├── AGENTS.md                                       # Quy tắc dự án luôn kích hoạt (Always-on Rule)
├── context.md                                      # Tài liệu ngữ cảnh & kế hoạch tổng thể (file hiện tại)
├── .agents/
│   └── skills/
│       └── warrior-holo-can-3d/
│           ├── SKILL.md                            # Skill chuẩn hóa hiệu ứng Holo Can 3D
│           └── references/
│               └── renderer-and-glsl-spec.md       # Đặc tả Three.js r180, GLSL Shader & Rig nắp lon
├── public/
│   ├── landing-pages/
│   │   └── warrior-holo-can.html                   # Scene 3D Full HTML + Three.js r180 + Custom GLSL
│   ├── textures/
│   │   ├── can_wrap_peach.webp                     # UV Texture 360° (2048x1024) - Vị Đào
│   │   ├── can_wrap_grape.webp                     # UV Texture 360° (2048x1024) - Vị Nho
│   │   ├── can_wrap_kiwi.webp                      # UV Texture 360° (2048x1024) - Vị Kiwi
│   │   └── can_wrap_blueberry.webp                 # UV Texture 360° (2048x1024) - Vị Việt Quất
│   └── mascots/
│       ├── mascot_peach_bunny.webp                 # Linh vật Thỏ Hồng (cắt từ ô 3 mascot_4_vi.png)
│       ├── mascot_grape_bear.webp                  # Linh vật Gấu Tím (cắt từ ô 2 mascot_4_vi.png)
│       ├── mascot_kiwi_wolf.webp                   # Linh vật Sói Xanh Lá (cắt từ ô 1 mascot_4_vi.png)
│       └── mascot_blueberry_lynx.webp              # Linh vật Mèo Lam (cắt từ ô 4 mascot_4_vi.png)
├── src/
│   ├── effects/
│   │   └── warrior-holo-can/
│   │       ├── WarriorHoloCan.tsx                  # Lazy-loaded React iframe host & postMessage bridge
│   │       └── styles.css                          # Khung kích thước & overflow-controlled .effect-frame
│   ├── config/
│   │   └── flavors.ts                              # Cấu hình 4 hương vị, màu Neon, Vitamin & Mascot
│   ├── components/
│   │   └── sections/
│   │       ├── NavbarHUD.tsx                       # Thanh Cyber-HUD, công tắc Fizz Audio & thanh Energy
│   │       ├── HeroShowcase.tsx                    # Sân khấu Hero 3 cột nhúng <WarriorHoloCan /> + 4 Orb vị
│   │       ├── MascotCrewSection.tsx               # 4 thẻ nghiêng "Meet The Warrior Crew"
│   │       ├── CanAnatomySection.tsx               # Điều khiển Inspector 360° (0°/120°/180°/Lid) & Ice Level
│   │       └── FooterCTA.tsx                       # Banner chốt đơn đa kênh & Footer TCP Việt Nam
│   ├── App.tsx
│   └── main.tsx
└── package.json
```

### 6.3. Chuẩn Giải phóng Tài nguyên, Hiệu năng & Kiểm chứng (Verification & Teardown Contract)
- **Độ phân giải gốc sắc nét & 60 FPS:** Render ở `Math.min(window.devicePixelRatio, 2)` với MSAA RenderTarget cho `EffectComposer`; tối ưu 2 file PNG gốc (~13 MB) xuống WebP `< 1.2 MB`.
- **Quản lý Vòng đời & Giải phóng Bộ nhớ Tuyệt đối (Zero-Leak Teardown):** Khi đóng hoặc hủy scene, bắt buộc giải phóng toàn bộ `requestAnimationFrame`, `ResizeObserver`, event listeners, `AudioContext`, mọi `BufferGeometry`, `Material`, `Texture`, `WebGLRenderTarget`/framebuffer, các pass của `EffectComposer` và `WebGLRenderer`.
- **Chịu lỗi & Trợ năng:** Xử lý đầy đủ `webglcontextlost` / `webglcontextrestored`, tạm dừng render khi chuyển tab (`visibilitychange`), tuân thủ `prefers-reduced-motion` và điều khiển bàn phím toàn diện (`F`, `O`/`Space`, `R`, `1-4`, phím mũi tên).

---

## 7. Lộ trình Triển khai 6 Giai đoạn (Implementation Roadmap)

### Giai đoạn 1: Tiền xử lý Tài nguyên Đồ họa (Asset Preparation)
- [ ] Cắt tách 4 linh vật từ `mascot_4_vi.png` theo đúng tọa độ ánh xạ (Sói Kiwi, Gấu Nho, Thỏ Đào, Mèo Việt Quất), xử lý viền/nền và xuất `.webp` tối ưu.
- [ ] Tạo 4 bộ **UV Cylindrical Texture 360° (`2048×1024`)** từ `Gemini_Generated_Image_fe03eed0cc6329d3.png`, ghép liền mạch mặt sau (Bảng thành phần Vitamin B3, B6, B12, mã vạch, dung tích `325ml`, logo TCPVN).

### Giai đoạn 2: Xây dựng Core Renderer `/landing-pages/warrior-holo-can.html` (Three.js r180 + Custom GLSL)
- [ ] Khởi tạo tài liệu Full HTML với import map **Three.js `r180`**, `RoomEnvironment` PMREM và pipeline 3 lớp **`RenderPass` + `UnrealBloomPass` + `FinishPass`**.
- [ ] Dựng mô hình 3D lon nhôm 325ml phân cấp chuẩn (`CanBodyMesh`, `CanChimeRims`, `CanLidDeck`, `PullTabPivot`, `MouthSealPivot`) và viết **Custom GLSL Holographic Foil & Condensation Shader**.

### Giai đoạn 3: Lập trình Bộ Tương tác Xúc Giác 360° & Mở Nắp Lon (`Pop-the-Tab`)
- [ ] Hoàn thiện tương tác nghiêng theo con trỏ + ánh sáng nhũ Holo động, kéo xoay 360° quán tính, lật nhanh `180°` (`Double-click` / `F`), thu phóng `Wheel`, phím mũi tên, đổi 4 vị `Spin-Swap` (`1–4`) và `R` reset.
- [ ] Lập trình cơ chế Raycast kéo/click khoen nắp (`+38°` đòn bẩy khoen / `-58°` gập miếng chắn miệng lon), hiệu ứng khói lạnh CO₂ + hạt bọt ga/tàn lửa Neon và âm thanh `Web Audio API`.

### Giai đoạn 4: Xây dựng Khung Giao diện React Host & Đồng bộ `postMessage`
- [ ] Khởi tạo shell ứng dụng `Vite + React + TypeScript + Tailwind CSS`, tạo component lazy-loaded `WarriorHoloCan.tsx` (`.effect-frame`) nhúng mượt `/landing-pages/warrior-holo-can.html`.
- [ ] Kết nối giao thức `postMessage` đồng bộ 2 chiều giữa các nút UI trên trang và scene 3D bên trong mà không reload khung hình.

### Giai đoạn 5: Hoàn thiện Các Phân khu Nội dung Landing Page
- [ ] Dựng **Navbar Cyber-HUD**, **Hero 3D Stage** (kèm 4 Orb đổi vị dọc & hiệu ứng triệu hồi Mascot khi bật nắp), **"Meet The Warrior Crew"** (4 thẻ nghiêng Mascot), **"360° Energy Anatomy"** và **Footer CTA**.

### Giai đoạn 6: Kiểm chứng Chất lượng & Giải phóng Tài nguyên (Verification Contract)
- [ ] Kiểm thử toàn diện trên Desktop/Mobile (High-DPI, coarse-pointer touch, `prefers-reduced-motion`, ẩn/hiện tab, `webglcontextlost`) và xác nhận `disposeScene()` giải phóng sạch 100% tài nguyên WebGL không báo lỗi Console.
