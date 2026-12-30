import React, { useEffect, useRef } from "react";
import "./styles.css";

export type WarriorVariant = "peach" | "grape" | "kiwi" | "blueberry";
export type WarriorFinishMode = "holo" | "frost" | "chrome";

export interface WarriorHoloCanProps {
  variant?: WarriorVariant;
  finish?: WarriorFinishMode;
  isOpen?: boolean;
  muted?: boolean;
  onCanOpened?: (variant: WarriorVariant) => void;
  onCanReset?: (variant: WarriorVariant) => void;
  onVariantChange?: (variant: WarriorVariant) => void;
}

export function WarriorHoloCan({
  variant = "grape",
  finish = "holo",
  isOpen,
  muted = false,
  onCanOpened,
  onCanReset,
  onVariantChange,
}: WarriorHoloCanProps) {
  const iframeRef = useRef<HTMLIFrameElement | null>(null);
  const initialVariant = useRef(variant);

  useEffect(() => {
    const win = iframeRef.current?.contentWindow;
    if (!win) return;
    win.postMessage({ type: "WARRIOR_SET_VARIANT", variant }, "*");
  }, [variant]);

  useEffect(() => {
    const win = iframeRef.current?.contentWindow;
    if (!win) return;
    win.postMessage({ type: "WARRIOR_SET_FINISH", finish }, "*");
  }, [finish]);

  useEffect(() => {
    const win = iframeRef.current?.contentWindow;
    if (!win || typeof isOpen !== "boolean") return;
    win.postMessage(
      { type: isOpen ? "WARRIOR_TRIGGER_OPEN" : "WARRIOR_RESET_CAN" },
      "*"
    );
  }, [isOpen]);

  useEffect(() => {
    const win = iframeRef.current?.contentWindow;
    if (!win) return;
    win.postMessage({ type: "WARRIOR_SET_AUDIO", muted }, "*");
  }, [muted]);

  useEffect(() => {
    const handleMessage = (event: MessageEvent) => {
      const data = event.data;
      if (!data || typeof data !== "object") return;
      if (data.type === "WARRIOR_CAN_OPENED") {
        onCanOpened?.(data.variant);
      } else if (data.type === "WARRIOR_CAN_RESET") {
        onCanReset?.(data.variant);
      } else if (data.type === "WARRIOR_VARIANT_CHANGED") {
        onVariantChange?.(data.variant);
      }
    };
    window.addEventListener("message", handleMessage);
    return () => window.removeEventListener("message", handleMessage);
  }, [onCanOpened, onCanReset, onVariantChange]);

  return (
    <div className="effect-frame">
      <iframe
        ref={iframeRef}
        className="effect-iframe"
        title="Warrior 3D Holographic Energy Can"
        src={`/landing-pages/warrior-holo-can.html?variant=${initialVariant.current}`}
        allow="autoplay; fullscreen"
        loading="lazy"
      />
    </div>
  );
}
export default WarriorHoloCan;
