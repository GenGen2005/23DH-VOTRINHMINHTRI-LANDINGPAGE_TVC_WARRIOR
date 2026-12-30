// ============================================================================
// WARRIOR 3D LANDING PAGE CONTROLLER (Host <-> Three.js r180 Iframe Bridge)
// ============================================================================

const FLAVOR_DATA = {
  grape: {
    id: "grape",
    badge: "NƯỚC TĂNG LỰC CÓ GA · VỊ NHO · 325ML",
    subtitle:
      "Bùng nổ hương nho tím điện tử kết hợp ga lạnh sảng khoái & tổ hợp Vitamin B3, B6, B12. Xoay lon 3D 360° và bật khoen nắp khai phóng chiến binh Volt Bear!",
    mascotImg: "./public/assets/mascots/mascot_grape_bear.png",
    mascotFallback: "./assets/mascots/mascot_grape_bear.png",
    canThumb: "./public/assets/cans/can_thumb_grape.png",
    canThumbFallback: "./assets/cans/can_thumb_grape.png",
    crewTitle: "VOLT BEAR · VỊ NHO",
  },
  peach: {
    id: "peach",
    badge: "NƯỚC TĂNG LỰC CÓ GA · VỊ ĐÀO · 325ML",
    subtitle:
      "Ngọt thơm hương đào hồng bứt phá tốc độ cùng lớp ga tê mát & Vitamin B3, B6, B12 nạp nhanh sự tập trung. Xoay 360° và bật nắp triệu hồi Blaze Bunny!",
    mascotImg: "./public/assets/mascots/mascot_peach_bunny.png",
    mascotFallback: "./assets/mascots/mascot_peach_bunny.png",
    canThumb: "./public/assets/cans/can_thumb_peach.png",
    canThumbFallback: "./assets/cans/can_thumb_peach.png",
    crewTitle: "BLAZE BUNNY · VỊ ĐÀO",
  },
  kiwi: {
    id: "kiwi",
    badge: "NƯỚC TĂNG LỰC CÓ GA · VỊ KIWI · 325ML",
    subtitle:
      "Chua ngọt thanh mát kiwi tươi đánh thức phản xạ cực nhạy cho game thủ & Gen Z năng động. Xoay lon 3D 360° và bật nắp đánh thức Venom Wolf!",
    mascotImg: "./public/assets/mascots/mascot_kiwi_wolf.png",
    mascotFallback: "./assets/mascots/mascot_kiwi_wolf.png",
    canThumb: "./public/assets/cans/can_thumb_kiwi.png",
    canThumbFallback: "./assets/cans/can_thumb_kiwi.png",
    crewTitle: "VENOM WOLF · VỊ KIWI",
  },
  blueberry: {
    id: "blueberry",
    badge: "NƯỚC TĂNG LỰC CÓ GA · VỊ VIỆT QUẤT · 325ML",
    subtitle:
      "Mát lạnh sâu hương việt quất băng giá giúp trí não tỉnh táo tức thì, xua tan mệt mỏi với Vitamin B3, B6, B12. Bật nắp khai phóng Frost Lynx!",
    mascotImg: "./public/assets/mascots/mascot_blueberry_lynx.png",
    mascotFallback: "./assets/mascots/mascot_blueberry_lynx.png",
    canThumb: "./public/assets/cans/can_thumb_blueberry.png",
    canThumbFallback: "./assets/cans/can_thumb_blueberry.png",
    crewTitle: "FROST LYNX · VỊ VIỆT QUẤT",
  },
};

let currentFlavor = "grape";
let isCanOpened = false;
let isAudioMuted = false;

const iframeEl = document.getElementById("warrior-holo-iframe");
const heroTagEl = document.getElementById("hero-tag-box");
const heroSubEl = document.getElementById("hero-subtitle");
const btnHeroOpenEl = document.getElementById("btn-hero-open");
const btnHeroFlipEl = document.getElementById("btn-hero-flip");
const statusTextEl = document.getElementById("energy-status-text");
const sfxToggleBtn = document.getElementById("btn-sfx-toggle");
const bannerMascotEl = document.getElementById("banner-mascot-img");
const trioImgs = document.querySelectorAll(".js-trio-can-img");

function sendToHoloCan(payload) {
  if (iframeEl && iframeEl.contentWindow) {
    iframeEl.contentWindow.postMessage(payload, "*");
  }
}

function resolveImgWithFallback(imgEl, primarySrc, fallbackSrc) {
  imgEl.onerror = () => {
    imgEl.onerror = null;
    imgEl.src = fallbackSrc;
  };
  imgEl.src = primarySrc;
}

function applyFlavorUI(flavorKey, notifyIframe = true) {
  if (!FLAVOR_DATA[flavorKey]) return;
  currentFlavor = flavorKey;
  const info = FLAVOR_DATA[flavorKey];

  document.body.setAttribute("data-flavor", flavorKey);
  heroTagEl.textContent = info.badge;
  heroSubEl.textContent = info.subtitle;

  if (bannerMascotEl) {
    resolveImgWithFallback(bannerMascotEl, info.mascotFallback, info.mascotImg);
  }
  trioImgs.forEach((img) => {
    resolveImgWithFallback(img, info.canThumbFallback, info.canThumb);
  });

  // Sync active classes across Hero pills, Crew cards, and 01 Flavor Swatches
  document.querySelectorAll("[data-select-flavor]").forEach((el) => {
    el.classList.toggle("active", el.getAttribute("data-select-flavor") === flavorKey);
  });

  if (isCanOpened) {
    updateCanOpenUI(true);
  }

  if (notifyIframe) {
    sendToHoloCan({ type: "WARRIOR_SET_VARIANT", variant: flavorKey });
  }
}

function updateCanOpenUI(opened) {
  isCanOpened = opened;
  document.body.classList.toggle("can-opened", opened);

  if (opened) {
    statusTextEl.textContent = `⚡ ENERGY UNLEASHED! CO₂ FIZZ ACTIVE · ${FLAVOR_DATA[currentFlavor].crewTitle}`;
    btnHeroOpenEl.innerHTML = `<span>🔒 ĐÓNG NẮP / THỬ LẠI</span> <span>→</span>`;
  } else {
    statusTextEl.textContent = `SEALED · KÉO XOAY 360° HOẶC BẤM BẬT NẮP LON`;
    btnHeroOpenEl.innerHTML = `<span>⚡ BẬT NẮP LON NGAY</span> <span>→</span>`;
  }

  document.querySelectorAll("[data-can-action]").forEach((btn) => {
    const act = btn.getAttribute("data-can-action");
    btn.classList.toggle("active", (opened && act === "open") || (!opened && act === "reset"));
  });
}

// ============================================================================
// FULL-SCREEN CARBONATED SODA SPRAY & FOAM TRANSITION (MEET THE CREW -> 3D CAN)
// ============================================================================
const SODA_THEMES = {
  kiwi: {
    deep: "#1b4d06",
    mid: "#59a814",
    bright: "#9eff1a",
    foam: "#ecfccb",
    bubbleRim: "rgba(220, 255, 175, 0.88)",
  },
  grape: {
    deep: "#2e0b66",
    mid: "#7e22ce",
    bright: "#d946ef",
    foam: "#f5d0fe",
    bubbleRim: "rgba(245, 208, 254, 0.88)",
  },
  peach: {
    deep: "#7a0c2e",
    mid: "#e11d48",
    bright: "#ff6b9d",
    foam: "#ffe4e6",
    bubbleRim: "rgba(255, 228, 230, 0.88)",
  },
  blueberry: {
    deep: "#063266",
    mid: "#0284c7",
    bright: "#22d3ee",
    foam: "#e0f2fe",
    bubbleRim: "rgba(224, 242, 254, 0.88)",
  },
};

let sodaAudioCtx = null;
let isSodaSpraying = false;

function playSodaGeyserSFX() {
  if (isAudioMuted) return;
  try {
    const AudioCtx = window.AudioContext || window.webkitAudioContext;
    if (!AudioCtx) return;
    if (!sodaAudioCtx) sodaAudioCtx = new AudioCtx();
    if (sodaAudioCtx.state === "suspended") sodaAudioCtx.resume().catch(() => {});

    const ctx = sodaAudioCtx;
    const now = ctx.currentTime;

    // Pressurized fizzy soda geyser noise + sparkling bubble crackle (2.1s)
    const len = Math.floor(ctx.sampleRate * 2.15);
    const buffer = ctx.createBuffer(1, len, ctx.sampleRate);
    const out = buffer.getChannelData(0);
    for (let i = 0; i < len; i++) {
      const pop = Math.random() > 0.978 ? (Math.random() * 2 - 1) * 2.3 : 0;
      out[i] = (Math.random() * 2 - 1) * 0.52 + pop;
    }

    const src = ctx.createBufferSource();
    src.buffer = buffer;

    const filter = ctx.createBiquadFilter();
    filter.type = "bandpass";
    filter.frequency.setValueAtTime(1400, now);
    filter.frequency.exponentialRampToValueAtTime(5200, now + 0.55);
    filter.frequency.exponentialRampToValueAtTime(2800, now + 2.05);
    filter.Q.value = 0.7;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.001, now);
    gain.gain.linearRampToValueAtTime(0.34, now + 0.22);
    gain.gain.setValueAtTime(0.30, now + 1.05);
    gain.gain.exponentialRampToValueAtTime(0.002, now + 2.1);

    src.connect(filter).connect(gain).connect(ctx.destination);
    src.start(now);
    src.stop(now + 2.12);
  } catch {}
}

function triggerFullScreenSodaTransition(flavorKey, clickEvent) {
  const canvas = document.getElementById("soda-spray-canvas");
  if (!canvas || isSodaSpraying) {
    applyFlavorUI(flavorKey, true);
    document.getElementById("hero-stage")?.scrollIntoView({ behavior: "smooth" });
    return;
  }

  const palette = SODA_THEMES[flavorKey] || SODA_THEMES.kiwi;
  const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  if (reducedMotion) {
    applyFlavorUI(flavorKey, true);
    document.getElementById("hero-stage")?.scrollIntoView({ behavior: "smooth" });
    return;
  }

  isSodaSpraying = true;
  playSodaGeyserSFX();

  const ctx = canvas.getContext("2d");
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  let W = window.innerWidth;
  let H = window.innerHeight;
  canvas.width = Math.floor(W * dpr);
  canvas.height = Math.floor(H * dpr);
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  canvas.classList.add("active");

  const originX = clickEvent && typeof clickEvent.clientX === "number" ? clickEvent.clientX : W * 0.5;
  const originY = clickEvent && typeof clickEvent.clientY === "number" ? clickEvent.clientY : H * 0.72;

  // High-speed initial eruption droplets shooting from clicked card across full screen
  const droplets = Array.from({ length: 115 }, () => {
    const ang = -Math.PI * 0.5 + (Math.random() - 0.5) * 1.95;
    const spd = 750 + Math.random() * 1450;
    return {
      x: originX + (Math.random() - 0.5) * 70,
      y: originY + (Math.random() - 0.5) * 40,
      vx: Math.cos(ang) * spd,
      vy: Math.sin(ang) * spd - 240,
      r: 5 + Math.random() * 20,
      isFoam: Math.random() > 0.42,
    };
  });

  // 240 Carbonated CO2 Bubbles rising inside the soda flood
  const bubbles = Array.from({ length: 240 }, () => ({
    x: Math.random() * W,
    y: H + Math.random() * H * 0.9,
    r: 3 + Math.random() * 22,
    vy: 260 + Math.random() * 580,
    wobbleAmp: 14 + Math.random() * 34,
    wobbleFreq: 3 + Math.random() * 5,
    phase: Math.random() * Math.PI * 2,
  }));

  // 42 Frothy Foam Cloud Puffs along the crest & top head
  const foamPuffs = Array.from({ length: 44 }, (_, i) => ({
    xRatio: (i / 43) + (Math.random() - 0.5) * 0.03,
    yOffset: (Math.random() - 0.5) * 34,
    r: 36 + Math.random() * 54,
    pulse: Math.random() * Math.PI * 2,
  }));

  const TOTAL_MS = 2250;
  const startTime = performance.now();
  let switchedStage = false;
  let lastNow = startTime;

  function drawWavePath(yBase, amp, freq, phaseShift, fillBottom = true) {
    ctx.beginPath();
    const steps = 36;
    for (let i = 0; i <= steps; i++) {
      const x = (i / steps) * W;
      const wave =
        Math.sin((i / steps) * Math.PI * freq + phaseShift) * amp +
        Math.cos((i / steps) * Math.PI * (freq * 1.7) - phaseShift * 1.3) * (amp * 0.45);
      const y = yBase + wave;
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    }
    if (fillBottom) {
      ctx.lineTo(W, H + 120);
      ctx.lineTo(0, H + 120);
    } else {
      ctx.lineTo(W, -120);
      ctx.lineTo(0, -120);
    }
    ctx.closePath();
  }

  function frame(now) {
    const dt = Math.min((now - lastNow) / 1000, 0.05);
    lastNow = now;
    const elapsed = now - startTime;
    const p = Math.min(1, elapsed / TOTAL_MS);

    ctx.clearRect(0, 0, W, H);

    // Behind peak full-screen soda foam (p >= 0.36), switch 3D can flavor & jump cleanly to 3D Hero stage!
    if (!switchedStage && p >= 0.36) {
      switchedStage = true;
      applyFlavorUI(flavorKey, true);
      sendToHoloCan({ type: "WARRIOR_INSPECT_ANGLE", yawDeg: -10, pitchDeg: 16 });
      window.scrollTo({ top: 0, behavior: "instant" });
    }

    // 1. Eruption Spray Jets & Splash Droplets (0.00 -> 0.52)
    if (p < 0.55) {
      const jetAlpha = p < 0.35 ? 1 : 1 - (p - 0.35) / 0.2;
      ctx.save();
      ctx.globalAlpha = Math.max(0, jetAlpha);
      for (const d of droplets) {
        d.vy += 980 * dt;
        d.x += d.vx * dt;
        d.y += d.vy * dt;
        ctx.beginPath();
        ctx.arc(d.x, d.y, d.r, 0, Math.PI * 2);
        ctx.fillStyle = d.isFoam ? palette.foam : palette.bright;
        ctx.fill();
      }
      ctx.restore();
    }

    // 2. Compute Full-Screen Soda Flood Level & Clearing Curtain
    // Phase A (0..0.34): Soda surges UP from bottom (H+80 -> -90)
    // Phase B (0.34..0.60): Full-screen fizzy soda immersion (-90)
    // Phase C (0.60..1.00): Foam & soda surge UP and evaporate off the top, revealing 3D Can stage!
    let topEdgeY = H + 80;
    let bottomEdgeY = H + 120;
    let globalFade = 1.0;

    if (p < 0.34) {
      const k = 1 - Math.pow(1 - p / 0.34, 2.6);
      topEdgeY = (H + 80) * (1 - k) + (-95) * k;
    } else if (p < 0.60) {
      topEdgeY = -95;
    } else {
      const k = (p - 0.60) / 0.40;
      const easeOut = 1 - Math.pow(1 - k, 2.2);
      topEdgeY = -95;
      bottomEdgeY = (H + 90) * (1 - easeOut) + (-110) * easeOut;
      globalFade = 1 - Math.pow(k, 2.8) * 0.55;
    }

    ctx.save();
    ctx.globalAlpha = globalFade;

    // Clip between rising top crest (during flood-in) and rising bottom foam clear-line (during reveal)
    ctx.beginPath();
    const steps = 38;
    const tSec = elapsed * 0.001;
    for (let i = 0; i <= steps; i++) {
      const x = (i / steps) * W;
      const wTop = Math.sin((i / steps) * Math.PI * 3.5 + tSec * 11) * 24;
      const y = topEdgeY + wTop;
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    }
    for (let i = steps; i >= 0; i--) {
      const x = (i / steps) * W;
      const wBot = Math.sin((i / steps) * Math.PI * 4.0 - tSec * 12) * 26;
      const y = bottomEdgeY + wBot;
      ctx.lineTo(x, y);
    }
    ctx.closePath();
    ctx.save();
    ctx.clip();

    // Rich Carbonated Beverage Liquid Gradient Fill
    const liqGrad = ctx.createLinearGradient(0, 0, 0, H);
    liqGrad.addColorStop(0, palette.bright);
    liqGrad.addColorStop(0.38, palette.mid);
    liqGrad.addColorStop(1, palette.deep);
    ctx.fillStyle = liqGrad;
    ctx.fillRect(0, 0, W, H);

    // Radial neon fizz glow in center
    const radGrad = ctx.createRadialGradient(W * 0.5, H * 0.45, 30, W * 0.5, H * 0.45, Math.max(W, H) * 0.65);
    radGrad.addColorStop(0, palette.foam);
    radGrad.addColorStop(0.28, palette.bright);
    radGrad.addColorStop(1, "rgba(0,0,0,0)");
    ctx.globalAlpha = globalFade * 0.42;
    ctx.fillStyle = radGrad;
    ctx.fillRect(0, 0, W, H);
    ctx.globalAlpha = globalFade;

    // 3. Draw 240 Effervescent Glassy CO2 Bubbles Rising Inside the Soda
    for (const b of bubbles) {
      b.y -= b.vy * dt;
      if (b.y < -40) {
        b.y = H + 30;
        b.x = Math.random() * W;
      }
      const bx = b.x + Math.sin(tSec * b.wobbleFreq + b.phase) * b.wobbleAmp;

      ctx.beginPath();
      ctx.arc(bx, b.y, b.r, 0, Math.PI * 2);
      ctx.fillStyle = "rgba(255, 255, 255, 0.22)";
      ctx.fill();
      ctx.lineWidth = 1.6;
      ctx.strokeStyle = palette.bubbleRim;
      ctx.stroke();

      // Crisp white specular crescent highlight on each soda bubble
      ctx.beginPath();
      ctx.arc(bx - b.r * 0.32, b.y - b.r * 0.32, Math.max(1.2, b.r * 0.26), 0, Math.PI * 2);
      ctx.fillStyle = "rgba(255, 255, 255, 0.88)";
      ctx.fill();
    }

    ctx.restore(); // Remove liquid clip to draw thick frothy foam borders along crests!

    // 4. Thick Creamy Carbonated Foam Head Along Active Wave Crest(s)
    const drawFoamBand = (yCenter) => {
      if (yCenter < -85 || yCenter > H + 85) return;
      for (const fp of foamPuffs) {
        const fx = fp.xRatio * W;
        const fy =
          yCenter +
          fp.yOffset +
          Math.sin(fp.xRatio * Math.PI * 3.8 + tSec * 11) * 22;
        const rad = fp.r * (0.92 + Math.sin(tSec * 9 + fp.pulse) * 0.12);
        ctx.beginPath();
        ctx.arc(fx, fy, rad, 0, Math.PI * 2);
        ctx.fillStyle = palette.foam;
        ctx.fill();

        ctx.beginPath();
        ctx.arc(fx, fy - 6, rad * 0.72, 0, Math.PI * 2);
        ctx.fillStyle = "#ffffff";
        ctx.fill();
      }
    };

    if (p < 0.38) drawFoamBand(topEdgeY + 12);
    if (p >= 0.58) drawFoamBand(bottomEdgeY - 8);

    ctx.restore();

    if (p < 1) {
      requestAnimationFrame(frame);
    } else {
      ctx.clearRect(0, 0, W, H);
      canvas.classList.remove("active");
      isSodaSpraying = false;
    }
  }

  requestAnimationFrame(frame);
}

// Bind all flavor switchers (Hero pills, Crew cards, 01 Flavor swatches)
document.querySelectorAll("[data-select-flavor]").forEach((btn) => {
  btn.addEventListener("click", (event) => {
    const fl = btn.getAttribute("data-select-flavor");

    // In MEET THE CREW: trigger Full-Screen Flavor-Colored Soda Spray & return to 3D 360° Can stage!
    if (btn.classList.contains("crew-card")) {
      triggerFullScreenSodaTransition(fl, event);
      return;
    }

    applyFlavorUI(fl, true);
  });

  // Keyboard accessibility (Enter / Space) on Crew cards
  if (btn.classList.contains("crew-card")) {
    btn.addEventListener("keydown", (event) => {
      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        const fl = btn.getAttribute("data-select-flavor");
        const rect = btn.getBoundingClientRect();
        triggerFullScreenSodaTransition(fl, {
          clientX: rect.left + rect.width * 0.5,
          clientY: rect.top + rect.height * 0.5,
        });
      }
    });
  }
});

// Bind 02 FINISH shader swatches (HOLO FOIL / FROST ICE / RAW CHROME)
document.querySelectorAll("[data-select-finish]").forEach((btn) => {
  btn.addEventListener("click", () => {
    const finish = btn.getAttribute("data-select-finish");
    document.querySelectorAll("[data-select-finish]").forEach((b) =>
      b.classList.toggle("active", b === btn)
    );
    sendToHoloCan({ type: "WARRIOR_SET_FINISH", finish });
  });
});

// Bind 03 ACTION buttons & Turnaround Angle Trio buttons
document.querySelectorAll("[data-can-action]").forEach((btn) => {
  btn.addEventListener("click", () => {
    const action = btn.getAttribute("data-can-action");
    if (action === "open") {
      sendToHoloCan({ type: "WARRIOR_TRIGGER_OPEN" });
      document.getElementById("hero-stage")?.scrollIntoView({ behavior: "smooth", block: "nearest" });
    } else if (action === "flip") {
      sendToHoloCan({ type: "WARRIOR_FLIP_180" });
    } else if (action === "reset") {
      sendToHoloCan({ type: "WARRIOR_RESET_CAN", resetAngles: true });
    }
  });
});

document.querySelectorAll("[data-inspect-angle]").forEach((btn) => {
  btn.addEventListener("click", () => {
    const yawDeg = Number(btn.getAttribute("data-inspect-angle") || 0);
    const pitchDeg = Number(btn.getAttribute("data-inspect-pitch") || 10);
    document.querySelectorAll("[data-inspect-angle]").forEach((b) =>
      b.classList.toggle("active", b === btn)
    );
    sendToHoloCan({ type: "WARRIOR_INSPECT_ANGLE", yawDeg, pitchDeg });
    document.getElementById("hero-stage")?.scrollIntoView({ behavior: "smooth", block: "center" });
  });
});

// Hero Primary CTA ("BẬT NẮP LON NGAY") & Secondary ("LẬT 180° DINH DƯỠNG")
btnHeroOpenEl?.addEventListener("click", () => {
  sendToHoloCan({ type: "WARRIOR_TOGGLE_OPEN" });
});

btnHeroFlipEl?.addEventListener("click", () => {
  sendToHoloCan({ type: "WARRIOR_FLIP_180" });
});

// Top Navbar Audio SFX Toggle
sfxToggleBtn?.addEventListener("click", () => {
  isAudioMuted = !isAudioMuted;
  sfxToggleBtn.classList.toggle("active", !isAudioMuted);
  sfxToggleBtn.textContent = isAudioMuted ? "🔇 SFX: OFF" : "🔊 SFX: ON";
  sendToHoloCan({ type: "WARRIOR_SET_AUDIO", muted: isAudioMuted });
});

// Combo Order Modal
const modalEl = document.getElementById("combo-modal");
document.querySelectorAll(".js-open-combo-modal").forEach((btn) => {
  btn.addEventListener("click", () => modalEl?.classList.add("open"));
});
document.getElementById("modal-close-btn")?.addEventListener("click", () => {
  modalEl?.classList.remove("open");
});
modalEl?.addEventListener("click", (e) => {
  if (e.target === modalEl) modalEl.classList.remove("open");
});

// Listen for 2-way Events coming from Three.js r180 Holo Can Iframe
window.addEventListener("message", (event) => {
  const data = event.data;
  if (!data || typeof data !== "object") return;
  if (data.type === "WARRIOR_CAN_OPENED") {
    updateCanOpenUI(true);
  } else if (data.type === "WARRIOR_CAN_RESET") {
    updateCanOpenUI(false);
  } else if (data.type === "WARRIOR_VARIANT_CHANGED" && data.variant) {
    applyFlavorUI(data.variant, false);
  }
});

// Initialize default UI state
applyFlavorUI("grape", false);
updateCanOpenUI(false);
