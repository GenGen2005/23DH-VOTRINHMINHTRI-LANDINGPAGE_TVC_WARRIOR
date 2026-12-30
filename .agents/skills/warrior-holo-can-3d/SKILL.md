---
name: warrior-holo-can-3d
description: >-
  Builds, ports, and integrates the Warrior 3D Holographic Energy Drink Can renderer
  using Full HTML + pinned Three.js r180 + custom GLSL holographic metallic foil shaders +
  3-pass EffectComposer (render, bloom, finish) + 360-degree tactile rotation + interactive
  pull-tab opening mechanics, optionally wrapped in a lazy-loaded React iframe host.
  Use this skill throughout the Warrior Landing Page project whenever creating, editing,
  embedding, or debugging 3D drink can scenes, holographic shaders, flavor variants,
  can-opening VFX, or React host wrappers.
---

# Build Warrior 3D Holographic Drink Can (`warrior-holo-can-3d`)

## Description

Adapted from the verified `add-dark-souls-holo-card` architecture, replacing the flat trading card and sword shrine with the **Warrior 325ml 3D Aluminum Energy Drink Can** on an atmospheric Cyber-Energy stage. Features brushed metallic alloy rims, **custom GLSL layered holographic foil & condensation shaders**, drifting carbonated energy embers, pointer-reactive studio lighting, **tactile 360° drag rotation**, **180° front/back nutrition flip**, and **interactive physical pull-tab opening (`Pop-the-Tab`)**.

Do not substitute a simplified CSS/2D mockup or generic unshaded mesh, and do not require `@designcodeio/threeui`.

## Technologies & Runtime Contract

- **Runtime:** Self-contained Full HTML document + **pinned Three.js `r180`** (ES module import map via `jsDelivr`) + **custom GLSL** (`ShaderMaterial` / custom PBR foil chunks) + procedural/GLB rigged 3D can geometry & high-res WebP UV textures.
- **Host Boundary:** Can run directly as a standalone Full HTML document (`/landing-pages/warrior-holo-can.html` or root `index.html` scene) OR inside a sized, overflow-controlled, lazy-loaded React iframe host (`src/effects/warrior-holo-can/WarriorHoloCan.tsx`) synchronized via `variant` query params and `window.postMessage`.
- **Render Pipeline (Passes):** Three.js `EffectComposer` with:
  1. `RenderPass` (HDR physically-based 3D can + stage + particle embers)
  2. `UnrealBloomPass` (selective glow on neon speed-stripes, specular rim glints, fizz sparks, and mascot aura)
  3. `FinishPass` (custom GLSL final-frame color grade, subtle vignette, and dynamic flavor palette tint)
- **Supported Variants (`variant`):**
  - `"peach"` — Warrior Vị Đào (`#EA3866` / Blaze Bunny)
  - `"grape"` — Warrior Vị Nho (`#7B2CBF` / Volt Bear)
  - `"kiwi"` — Warrior Vị Kiwi (`#69B31E` / Venom Wolf)
  - `"blueberry"` — Warrior Vị Việt Quất (`#0077C8` / Frost Lynx)

## Detailed Renderer & Shader Reference

Before writing or modifying Three.js scene code, GLSL shaders, Pull-Tab rigging, or EffectComposer passes, read:
- [renderer-and-glsl-spec.md](./references/renderer-and-glsl-spec.md)

## Implementation Steps

1. **Inspect Project Context & Assets First:**
   - Read `d:\AICUOIKY\context.md` to confirm flavor tokens and exact crop indices for `Gemini_Generated_Image_fe03eed0cc6329d3.png` (4 cans) and `mascot_4_vi.png` (4 mascots).
2. **Author Complete Three.js r180 Scene Document:**
   - Pin Three.js to `0.180.0` via `<script type="importmap">` from `https://cdn.jsdelivr.net/npm/three@0.180.0/`.
   - Build the full rigged 3D can hierarchy (`CanRigGroup` → `CanBodyMesh`, `CanChimeRims`, `CanLidDeck`, `InnerOrificeVoid`, `CenterRivetMesh`, `PullTabPivot` → `PullTabMesh`, `MouthSealPivot` → `MouthSealFlap`, `FizzParticleOrigin`).
   - Apply the custom GLSL holographic metallic foil + condensation shader on `CanBodyMesh` and high-anisotropy brushed aluminum PBR material on `CanChimeRims`, `CanLidDeck`, and `PullTabMesh`.
3. **Wire the Complete Tactile Interaction Contract:**
   - **Pointer Tilt & Reactive Lighting:** Smoothly tilt the can rig and shift key/rim lights + GLSL holographic foil angle with pointer movement.
   - **Drag Rotation (`360°`):** Horizontal/vertical drag orbits the can smoothly through unlimited `360°` yaw with velocity damping so users inspect both front graphics and back Nutrition Facts (`Vitamin B3, B6, B12`).
   - **Interactive Pull-Tab Opening (`Pop-the-Tab`):** Clicking/dragging the top `PullTabMesh` via `Raycaster` (or pressing `O` / `Space`) lifts the tab lever `+38°`, folds `MouthSealFlap` inward `-58°`, triggers micro-recoil, bursts CO₂ mist + neon fizz particles, plays Web Audio pop/fizz SFX, and dispatches `{ type: "WARRIOR_CAN_OPENED", variant }` to the host UI.
   - **Keyboard & Mouse Shortcuts (Parity with Holo Card Contract):**
     - `Double-click body` or `F`: Smooth `180°` flip between Front Label and Back Nutrition Panel.
     - `O` or `Space` (or click/drag top pull-tab): Trigger / toggle **Open Can Tab** sequence.
     - `Wheel`: Clamped camera zoom (zooms toward top lid & condensation droplets).
     - `Arrow Keys`: Fine yaw (`←`/`→`) and pitch (`↑`/`↓`) rotation.
     - `1` / `2` / `3` / `4`: `360°` Spin-Swap to Peach, Grape, Kiwi, or Blueberry variant.
     - `R`: Reset rotation, tilt, zoom, and re-seal can to pristine state.
4. **Host Integration (If Using React Host):**
   - Place the authored scene at `/landing-pages/warrior-holo-can.html`.
   - Lazy-load only the lightweight React host wrapper (`WarriorHoloCan.tsx`); never bundle the raw HTML string into the React JS graph.
   - Give the host wrapper an explicit sized, overflow-controlled container (`effect-frame`) and communicate flavor changes / can-open events via `postMessage` without reloading the iframe.

## Guardrails

- **No Down-Grading:** Never replace the Three.js r180 + custom GLSL holographic shader + 3-pass composer pipeline with flat 2D images, CSS 3D transforms, or unlit basic materials.
- **Preserve Lifecycle Hygiene:** Every `requestAnimationFrame`, `ResizeObserver`, event listener, Web Audio context/node, geometry, buffer, texture, `WebGLRenderTarget`, composer pass, material, and `WebGLRenderer` MUST be deterministically disposed on teardown.
- **Resilience Required:** Always handle `prefers-reduced-motion: reduce`, `document.visibilitychange` (pause render loop when hidden), `touch-action` disambiguation on mobile, and `webglcontextlost` / `webglcontextrestored`.

## Verification Checklist

1. **Visual & Shader Fidelity:** Confirm brushed aluminum top/bottom rims, holographic rainbow/neon sheen sliding across the diagonal Warrior stripes on pointer move, subtle bloom on active flavor highlights, and readable back-of-can nutrition wrap at `180°`.
2. **Interaction Completeness:** Test pointer tilt, `360°` drag spin, `F` / double-click `180°` flip, top pull-tab raycast click & drag opening (`+38°` tab / `-58°` seal flap + fizz burst + audio), wheel zoom, arrow keys, `1-4` flavor spin-swap, and `R` reset.
3. **Device & Lifecycle Stress:** Verify native High-DPI sharpness (`dpr <= 2`), window resize, mobile coarse-pointer drag vs page scroll, tab visibility pause/resume, reduced-motion compliance, and zero WebGL errors/leaks in the browser console.
