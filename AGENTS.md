# Warrior 3D Landing Page — Project Rules (`AGENTS.md`)

## 1. Mandatory Project Context & Skill Activation
- Always read `d:\AICUOIKY\context.md` as the Single Source of Truth for brand identity, flavor-to-mascot asset mapping, UI/UX layout, and section architecture.
- **Mandatory 3D Renderer Skill (`warrior-holo-can-3d`):** Whenever building, modifying, embedding, or debugging any 3D Warrior Drink Can visual, shader, interaction, or host wrapper in this project, you **MUST** read and follow:
  - `.agents/skills/warrior-holo-can-3d/SKILL.md`
  - `.agents/skills/warrior-holo-can-3d/references/renderer-and-glsl-spec.md`

## 2. Non-Negotiable 3D Architecture Guardrails (Adapted from Holo Card Skill)
- **Subject Replacement:** Never render a flat trading card; apply the holographic foil, pointer-reactive studio lighting, drifting embers, and post-processing pipeline directly onto the **3D Warrior 325ml Aluminum Drink Can** (`CanRigGroup` with rigged `PullTabPivot` and `MouthSealPivot`).
- **Runtime & Shader Fidelity:**
  - Use **Full HTML + pinned Three.js `r180`** (`https://cdn.jsdelivr.net/npm/three@0.180.0/` import map) + **custom GLSL** (layered holographic metallic foil shimmer on diagonal Warrior stripes + brushed aluminum anisotropy + chilled condensation micro-droplets).
  - Preserve the **3-pass `EffectComposer` pipeline**: `RenderPass` → `UnrealBloomPass` → custom GLSL `FinishPass` (filmic contrast, flavor palette grade, vignette & micro-grain).
  - If hosted inside a React landing page shell, load `/landing-pages/warrior-holo-can.html` via a lazy-loaded, sized, overflow-controlled `<iframe>` host (`WarriorHoloCan.tsx`) synchronized via `postMessage` and `variant="peach" | "grape" | "kiwi" | "blueberry"`, keeping the WebGL document out of the main JS bundle.
- **Tactile Interaction Contract:**
  - Pointer-reactive tilt & holographic specular lighting
  - Unlimited `360°` inertial drag rotation (front label + back Nutrition Facts `Vitamin B3, B6, B12`)
  - Interactive **Pull-Tab Can Opening** (click/drag top pull-tab or press `O` / `Space`: `+38°` tab lever lift, `-58°` inward mouth seal puncture, CO₂ vapor + neon fizz embers + Web Audio pop/fizz SFX)
  - `Double-click` or `F` for smooth `180°` Front/Back flip, `Wheel` zoom, `Arrow` keys fine rotation, `1`–`4` flavor spin-swap, and `R` reset.
- **Lifecycle & Teardown Hygiene:**
  - Handle High-DPI (`dpr <= 2`), responsive resize, mobile coarse-pointer touch disambiguation, `prefers-reduced-motion`, `visibilitychange` loop pause, and `webglcontextlost`.
  - Release every `requestAnimationFrame`, observer, event listener, audio node, geometry, buffer, texture, framebuffer/renderTarget, composer pass, material, and `WebGLRenderer` on teardown.

## 3. Critical Asset Mapping Reminder
- `Gemini_Generated_Image_fe03eed0cc6329d3.png` (Left → Right): `[1] Đào (Peach)` | `[2] Nho (Grape)` | `[3] Kiwi` | `[4] Việt Quất (Blueberry)`.
- `mascot_4_vi.png` (Left → Right): `[1] Sói Xanh (Kiwi)` | `[2] Gấu Tím (Grape)` | `[3] Thỏ Hồng (Đào)` | `[4] Mèo Lam (Việt Quất)`.
  *(Never pair index 1 of cans directly with index 1 of mascots — always map by `flavorId`!)*
