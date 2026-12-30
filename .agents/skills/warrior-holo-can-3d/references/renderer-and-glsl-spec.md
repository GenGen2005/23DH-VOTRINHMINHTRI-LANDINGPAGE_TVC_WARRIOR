# Warrior Holo Can 3D — Renderer, Custom GLSL & Rigging Specification

This reference defines the exact Three.js `r180` technical architecture required by the `warrior-holo-can-3d` skill.

---

## 1. Pinned Three.js `r180` Import Map

Always use the pinned `0.180.0` import map in `/landing-pages/warrior-holo-can.html` (or standalone HTML document):

```html
<script type="importmap">
{
  "imports": {
    "three": "https://cdn.jsdelivr.net/npm/three@0.180.0/build/three.module.js",
    "three/addons/": "https://cdn.jsdelivr.net/npm/three@0.180.0/examples/jsm/"
  }
}
</script>
```

Required addons from `three/addons/`:
- `postprocessing/EffectComposer.js`
- `postprocessing/RenderPass.js`
- `postprocessing/UnrealBloomPass.js`
- `postprocessing/ShaderPass.js`
- `postprocessing/OutputPass.js` (or integrated tone-mapping in custom `FinishPass`)
- `environments/RoomEnvironment.js` (for procedural crisp metallic studio reflections via `PMREMGenerator` without external `.hdr` network failures)

---

## 2. 3-Pass Composer Pipeline (Render + Bloom + Finish)

Configure `WebGLRenderer` and `EffectComposer` with High-DPI backing resolution:

- `renderer = new THREE.WebGLRenderer({ antialias: false, powerPreference: "high-performance", alpha: false })`
- `renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2))`
- `renderer.toneMapping = THREE.ACESFilmicToneMapping`
- `renderer.toneMappingExposure = 1.12`
- Use a multisampled `THREE.WebGLRenderTarget(width * dpr, height * dpr, { samples: 4, type: THREE.HalfFloatType })` for `EffectComposer` so metallic edges stay razor-sharp without aliasing.

### Pass Stack:
1. **`RenderPass(scene, camera)`**: Renders the 3D Warrior Can, stage pedestal/aura, and drifting energy embers / CO₂ fizz particles.
2. **`UnrealBloomPass(resolution, strength, radius, threshold)`**:
   - Recommended defaults: `strength = 0.42`, `radius = 0.65`, `threshold = 0.78` (spikes briefly to `strength = 0.85` during the `350ms` Pop-the-Tab energy rupture!).
3. **`FinishPass` (`ShaderPass` with custom GLSL)**:
   - Applies subtle radial vignette framing the dark `#08080C` stage.
   - Applies subtle flavor-tinted highlight grade (`uFlavorAccent` uniform interpolated smoothly on flavor change).
   - Adds ultra-fine animated dither/film micro-grain (`0.018` amplitude) to prevent gradient banding in the radial flavor aura.

---

## 3. Custom GLSL Holographic Foil & Condensation Can Shader

Instead of a plain `MeshStandardMaterial`, `CanBodyMesh` must combine physically-based aluminum shading with **custom GLSL holographic foil iridescence** (via `material.onBeforeCompile` on `MeshPhysicalMaterial` or a dedicated multi-light `ShaderMaterial`):

### Visual Layers in Fragment Shader:
1. **Base Cylindrical UV Wrap (`uLabelMap`, `2048 × 1024`)**:
   - `UV.x ∈ [0.0, 0.5]`: Front Warrior graphic (horned helmet & dual swords logo, `WARRIOR` wordmark, diagonal speed-stripes, `VỊ ĐÀO / NHO / KIWI / VIỆT QUẤT`, `VITAMIN B3, B6, B12`).
   - `UV.x ∈ [0.5, 1.0]`: Seamless back packaging wrap (silver metallic band continuation, Nutrition Facts table, TCP Vietnam info, `325ml` mark, barcode, aluminum recycling badge).
2. **Holographic Foil Mask & Iridescent Spectral Shift**:
   - Compute view-dependent Fresnel & pointer-reactive light angle: `float holoPhase = dot(normalize(vNormal), normalize(uPointerLightDir)) * 3.5 + vUv.y * 6.0 - vUv.x * 4.0 + uTime * 0.35;`
   - Apply spectral cosine palette (`0.5 + 0.5 * cos(6.28318 * (holoPhase + vec3(0.0, 0.33, 0.67)))`) masked specifically onto the **diagonal speed-stripes, metallic silver waistband, and Warrior emblem border**, creating an authentic collectible holographic foil shimmer as the user tilts or rotates the can!
3. **Anisotropic Brushed Aluminum Micro-Grain**:
   - High-frequency horizontal UV micro-striation (`sin(vUv.y * 1400.0)`) modulating roughness (`0.16` on silver bands, `0.26` on inked areas) so reflections stretch vertically along the cylinder like real rolled aluminum.
4. **Chilled Condensation Micro-Droplets**:
   - Procedural Voronoi / cellular droplet height + normal perturbation in GLSL (`uIceLevel ∈ [0.0, 1.0]`), adding sparkling high-gloss specular beads (`clearcoat = 1.0`) across the chilled can body.

---

## 4. Procedural / Rigged 325ml Sleek Can & Pull-Tab Hierarchy

Construct the 3D can at realistic normalized proportions (radius `R = 0.54`, height `H = 2.65`, centered at `y = 0`):

```text
CanTiltGroup (Pointer-reactive X/Z tilt + subtle idle breathing float)
 └── CanSpinGroup (360° Y-axis user drag rotation + F-key 180° flip + Arrow yaw)
      ├── CanBodyMesh (LatheGeometry: bottom dome taper -> straight cylinder -> upper neck taper)
      ├── CanTopBottomRims (Rolled aluminum seaming chimes, metalness: 0.95, roughness: 0.16)
      ├── CanLidDeck (Recessed top aluminum lid at y = +1.28 with scored mouth outline)
      │    ├── InnerOrificeVoid (Dark D-shaped cavity mesh beneath lid, color: #020204)
      │    ├── CenterRivetMesh (Polished aluminum pin at lid center [0, 0.015, 0])
      │    ├── MouthSealPivot (Positioned at inner hinge of mouth opening [0, 0.005, 0.10])
      │    │    └── MouthSealFlap (D-shaped aluminum hatch; rotates X from 0 rad to -1.01 rad / -58° inward!)
      │    ├── PullTabPivot (Positioned at CenterRivetMesh [0, 0.018, 0])
      │    │    └── PullTabMesh (Extruded ring tab with finger-hole at -Z and lever nose over +Z seal;
      │    │                     lifts X from 0 rad to +0.66 rad / +38° to press nose onto MouthSealFlap!)
      │    └── FizzParticleOrigin (World emitter anchor at [0, 0.02, 0.22] above opened orifice)
```

### Pull-Tab State Machine & Physics Choreography:
- **`SEALED`**: `PullTabPivot.rotation.x = 0`, `MouthSealPivot.rotation.x = 0`. Glowing hotspot ring pulses gently on `PullTabMesh`.
- **`PULLING` (Interactive Pointer Drag on Tab)**: Dragging upward maps pointer `Δy` continuously to `PullTabPivot.rotation.x ∈ [0, 0.66 rad]`. Releasing below `0.32 rad` springs back to `0`; exceeding `0.58 rad` commits to `POP_RUPTURE`.
- **`POP_RUPTURE` (One-Click on Tab, `O`/`Space` key, or Drag Threshold)**:
  1. `0ms–160ms`: `PullTabPivot.rotation.x` drives to `+0.66 rad` (`38°`); metallic strain synth click plays.
  2. `160ms–290ms`: Lever nose punctures seal — `MouthSealPivot.rotation.x` snaps down to `-1.01 rad` (`-58°`) into `InnerOrificeVoid`; can body recoils `y = -0.035` and rebounds; bloom spikes; crisp Web Audio **Pop + Pressurized CO₂ Hiss** fires!
  3. `290ms–520ms`: `PullTabPivot.rotation.x` settles naturally back to `+0.24 rad` (`~14°`).
- **`OPEN_FIZZING` & 3D Flavor Lightning VFX**:
  - **Solo Centered 3D Can & Clean Upper Viewport:** Render the 3D Warrior Can centered (`x = 0`) without a side mascot companion inside the WebGL canvas and without floating `[O]` / `[F]` HUD buttons above the 3D model.
  - **3D Volumetric Fractal Lightning (`LightningMesh`):** Camera-billboarded HDR ribbon quads (`18` trunks/forks × `17` binary-midpoint fractal spine points) erupting from `FizzParticleOrigin` and spiraling around the can body in each variant's signature electric color (`#df6bff` Grape, `#ff3879` Peach, `#9eff1a` Kiwi, `#14e4ff` Blueberry), paired with a dynamic flickering `lightningFlashLight`, `uElectricSurge` diagonal stripe pulse, and electric arc crackle Web Audio SFX.
  - `FizzParticles` emit rising translucent CO₂ vapor plumes + upward-arcing neon flavor fizz droplets from `FizzParticleOrigin`, accompanied by ambient drifting stage embers in the active flavor palette.

---

## 5. React Host Boundary & `postMessage` Protocol (Optional Host Mode)

When embedding `/landing-pages/warrior-holo-can.html` inside a React application (`src/effects/warrior-holo-can/WarriorHoloCan.tsx`):

- **Lazy-load only the wrapper component**; render `<iframe src="/landing-pages/warrior-holo-can.html?variant=peach" title="Warrior 3D Holographic Can" ... />` inside a sized `.effect-frame` container.
- **Parent → Iframe Messages:**
  - `{ type: "WARRIOR_SET_VARIANT", variant: "peach" | "grape" | "kiwi" | "blueberry" }` (Triggers `360°` Spin-Swap & shader uniform transition without reloading iframe!)
  - `{ type: "WARRIOR_TRIGGER_OPEN" }` / `{ type: "WARRIOR_RESET_CAN" }`
  - `{ type: "WARRIOR_SET_ICE", iceLevel: 0.0..1.0 }`
  - `{ type: "WARRIOR_INSPECT_ANGLE", yawDeg: 0 | 120 | 180, focusLid?: boolean }`
  - `{ type: "WARRIOR_SET_AUDIO", muted: boolean }`
- **Iframe → Parent Messages:**
  - `{ type: "WARRIOR_READY", variant }`
  - `{ type: "WARRIOR_CAN_OPENED", variant }` (Parent unlocks `100% OVERDRIVE` HUD & summons the corresponding Cyber-Mascot!)
  - `{ type: "WARRIOR_CAN_RESET", variant }`
  - `{ type: "WARRIOR_ROTATION_UPDATE", yawDeg }`

---

## 6. Mandatory Teardown & Resilience Contract

Every implementation must include a single `disposeScene()` function wired to `pagehide` / `beforeunload` (and React `useEffect` cleanup):
1. `cancelAnimationFrame(rafId)`
2. `resizeObserver.disconnect()`
3. Remove all `pointer*`, `wheel`, `keydown`, `dblclick`, `visibilitychange`, and `webglcontext*` listeners.
4. Close/disconnect `AudioContext` nodes if initialized.
5. Traverse `scene` and call `.dispose()` on every `BufferGeometry`, `Material`, and `Texture` (`map`, `normalMap`, `envMap`).
6. Dispose `pmremGenerator`, `composer.renderTarget1`, `composer.renderTarget2`, every pass with `.dispose()`, and finally `renderer.dispose()`.
