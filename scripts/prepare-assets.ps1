$ErrorActionPreference = "Stop"

$code = @"
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;
using System.IO;
using System.Runtime.InteropServices;

public class WarriorAssetPipeline
{
    public static void ProcessAll(string mascotInput, string canInput, string assetsRoot)
    {
        string mascotDir = Path.Combine(assetsRoot, "mascots");
        string canDir = Path.Combine(assetsRoot, "cans");
        string texDir = Path.Combine(assetsRoot, "textures");
        Directory.CreateDirectory(mascotDir);
        Directory.CreateDirectory(canDir);
        Directory.CreateDirectory(texDir);

        ExtractCleanMascots(mascotInput, mascotDir);
        string emblemPath = Path.Combine(canDir, "warrior_logo_emblem.png");
        ExtractCanThumbsAndEmblem(canInput, canDir, emblemPath);
        Generate360CanTextures(emblemPath, texDir);
    }

    private static void ExtractCleanMascots(string inputPath, string outDir)
    {
        using (Bitmap src = new Bitmap(inputPath))
        {
            int W = src.Width;
            int H = src.Height;

            // Sample true unobstructed studio background gradient per row from x=12 and x=W-12 (above watermark)
            int[] bgR = new int[H];
            int[] bgG = new int[H];
            int[] bgB = new int[H];
            for (int y = 0; y < H; y++)
            {
                Color cL = src.GetPixel(12, y);
                Color cR = src.GetPixel(W - 12, Math.Min(y, H - 200));
                bgR[y] = (cL.R + cR.R) / 2;
                bgG[y] = (cL.G + cR.G) / 2;
                bgB[y] = (cL.B + cR.B) / 2;
            }

            int[][] slices = new int[][] {
                new int[] { 70,  742 },   // 0: Kiwi Wolf
                new int[] { 738, 1345 },  // 1: Grape Bear
                new int[] { 1338, 1965 }, // 2: Peach Bunny
                new int[] { 1958, 2640 }  // 3: Blueberry Lynx
            };
            string[] names = new string[] {
                "mascot_kiwi_wolf.png",
                "mascot_grape_bear.png",
                "mascot_peach_bunny.png",
                "mascot_blueberry_lynx.png"
            };

            for (int i = 0; i < 4; i++)
            {
                int x0 = slices[i][0];
                int x1 = slices[i][1];
                int sw = x1 - x0;

                using (Bitmap tile = new Bitmap(sw, H, PixelFormat.Format32bppArgb))
                {
                    using (Graphics g = Graphics.FromImage(tile))
                    {
                        g.DrawImage(src, new Rectangle(0, 0, sw, H), new Rectangle(x0, 0, sw, H), GraphicsUnit.Pixel);
                    }

                    // For Grape Bear (i == 1), mask out tiny bottom-left Kiwi Wolf tail tip (x < 36, y > 1050)
                    if (i == 1)
                    {
                        for (int y = 1040; y < H; y++)
                            for (int x = 0; x < 42; x++)
                                tile.SetPixel(x, y, Color.FromArgb(255, bgR[y], bgG[y], bgB[y]));
                    }

                    // For Blueberry Lynx (i == 3), erase neutral gray/white Gemini 4-point star in bottom-right (x > sw*0.52, y > 1160)
                    if (i == 3)
                    {
                        for (int y = 1160; y < H; y++)
                        {
                            for (int x = (int)(sw * 0.52); x < sw; x++)
                            {
                                Color c = tile.GetPixel(x, y);
                                int chroma = Math.Max(c.R, Math.Max(c.G, c.B)) - Math.Min(c.R, Math.Min(c.G, c.B));
                                // Blue tail & shoes have strong blue chroma; Gemini star is neutral gray-white (chroma < 20)
                                if (chroma < 20 && c.R > 175)
                                {
                                    tile.SetPixel(x, y, Color.FromArgb(255, bgR[y], bgG[y], bgB[y]));
                                }
                            }
                        }
                    }

                    RemoveBackdropWithRowRef(tile, bgR, bgG, bgB);
                    Bitmap trimmed = TrimTransparent(tile, 14);
                    trimmed.Save(Path.Combine(outDir, names[i]), ImageFormat.Png);
                    trimmed.Dispose();
                }
            }
        }
    }

    private static void RemoveBackdropWithRowRef(Bitmap bmp, int[] rowR, int[] rowG, int[] rowB)
    {
        int w = bmp.Width;
        int h = bmp.Height;
        Rectangle rect = new Rectangle(0, 0, w, h);
        BitmapData data = bmp.LockBits(rect, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
        int stride = data.Stride;
        byte[] buf = new byte[stride * h];
        Marshal.Copy(data.Scan0, buf, 0, buf.Length);

        bool[] bg = new bool[w * h];
        Queue<int> q = new Queue<int>();

        Func<int, int, bool> isBgPixel = (nx, ny) => {
            int idx = ny * stride + nx * 4;
            int b = buf[idx], g = buf[idx + 1], r = buf[idx + 2];
            int maxC = Math.Max(r, Math.Max(g, b));
            int minC = Math.Min(r, Math.Min(g, b));
            int chroma = maxC - minC;
            int distRow = Math.Abs(r - rowR[ny]) + Math.Abs(g - rowG[ny]) + Math.Abs(b - rowB[ny]);

            bool isStudioGray = (chroma < 22 && distRow < 64 && r > 152);
            bool isFloorShadow = (ny > (int)(h * 0.84) && chroma < 20 && r > 136 && distRow < 135);
            return isStudioGray || isFloorShadow;
        };

        Action<int, int> trySeed = (sx, sy) => {
            int p = sy * w + sx;
            if (!bg[p] && isBgPixel(sx, sy))
            {
                bg[p] = true;
                q.Enqueue(p);
            }
        };

        for (int x = 0; x < w; x++) { trySeed(x, 0); trySeed(x, h - 1); }
        for (int y = 0; y < h; y++) { trySeed(0, y); trySeed(w - 1, y); }

        // Seed enclosed studio gaps between legs & under arms (y in 58%..95%)
        for (int y = (int)(h * 0.58); y < (int)(h * 0.95); y++)
        {
            for (int x = (int)(w * 0.22); x < (int)(w * 0.78); x++)
            {
                int idx = y * stride + x * 4;
                int b = buf[idx], g = buf[idx + 1], r = buf[idx + 2];
                int chroma = Math.Max(r, Math.Max(g, b)) - Math.Min(r, Math.Min(g, b));
                int distRow = Math.Abs(r - rowR[y]) + Math.Abs(g - rowG[y]) + Math.Abs(b - rowB[y]);
                if (chroma < 12 && distRow < 26 && r > 182)
                {
                    int p = y * w + x;
                    if (!bg[p]) { bg[p] = true; q.Enqueue(p); }
                }
            }
        }

        int[] dxs = { 1, -1, 0, 0 };
        int[] dys = { 0, 0, 1, -1 };
        while (q.Count > 0)
        {
            int cur = q.Dequeue();
            int cx = cur % w;
            int cy = cur / w;
            for (int d = 0; d < 4; d++)
            {
                int nx = cx + dxs[d];
                int ny = cy + dys[d];
                if (nx < 0 || nx >= w || ny < 0 || ny >= h) continue;
                int np = ny * w + nx;
                if (!bg[np] && isBgPixel(nx, ny))
                {
                    bg[np] = true;
                    q.Enqueue(np);
                }
            }
        }

        for (int y = 0; y < h; y++)
        {
            for (int x = 0; x < w; x++)
            {
                int p = y * w + x;
                int idx = y * stride + x * 4;
                if (bg[p])
                {
                    buf[idx + 3] = 0;
                }
                else
                {
                    int bgN = 0;
                    if (x > 0 && bg[p - 1]) bgN++;
                    if (x < w - 1 && bg[p + 1]) bgN++;
                    if (y > 0 && bg[p - w]) bgN++;
                    if (y < h - 1 && bg[p + w]) bgN++;
                    if (bgN > 0) buf[idx + 3] = (byte)(255 - bgN * 45);
                }
            }
        }

        Marshal.Copy(buf, 0, data.Scan0, buf.Length);
        bmp.UnlockBits(data);
    }

    private static void ExtractCanThumbsAndEmblem(string inputPath, string canDir, string emblemSavePath)
    {
        using (Bitmap src = new Bitmap(inputPath))
        {
            int H = src.Height;
            int[][] slices = new int[][] {
                new int[] { 150, 720 },
                new int[] { 760, 1330 },
                new int[] { 1365, 1935 },
                new int[] { 1970, 2540 }
            };
            string[] names = new string[] {
                "can_thumb_peach.png",
                "can_thumb_grape.png",
                "can_thumb_kiwi.png",
                "can_thumb_blueberry.png"
            };

            for (int i = 0; i < 4; i++)
            {
                int x0 = slices[i][0];
                int sw = slices[i][1] - x0;
                using (Bitmap tile = new Bitmap(sw, H, PixelFormat.Format32bppArgb))
                {
                    using (Graphics g = Graphics.FromImage(tile))
                        g.DrawImage(src, new Rectangle(0, 0, sw, H), new Rectangle(x0, 0, sw, H), GraphicsUnit.Pixel);
                    RemoveWhiteCanBackdrop(tile);
                    Bitmap trimmed = TrimTransparent(tile, 8);
                    trimmed.Save(Path.Combine(canDir, names[i]), ImageFormat.Png);
                    trimmed.Dispose();
                }
            }

            // Unwrap authentic black Warrior emblem from Kiwi can + generate clean white outer shield contour
            int yProbe = 450;
            int actualL = 1365, actualR = 1935;
            for (int x = 1365; x < 1935; x++) { Color c = src.GetPixel(x, yProbe); if (c.R < 225 || c.G < 225 || c.B < 225) { actualL = x; break; } }
            for (int x = 1934; x > 1365; x--) { Color c = src.GetPixel(x, yProbe); if (c.R < 225 || c.G < 225 || c.B < 225) { actualR = x; break; } }

            double centerX = 0.5 * (actualL + actualR);
            double radius = 0.5 * (actualR - actualL);
            int yTop = 265, yBot = 690;
            int outW = 860, outH = 600;

            bool[,] darkMask = new bool[outW, outH];
            double maxTheta = 1.15;

            for (int oy = 0; oy < outH; oy++)
            {
                double v = (double)oy / (outH - 1);
                double sy = yTop + v * (yBot - yTop);
                for (int ox = 0; ox < outW; ox++)
                {
                    double u = (double)ox / (outW - 1);
                    // Exclude far-right speck below registered mark
                    if (u > 0.94 && v > 0.56) continue;
                    if (u > 0.92 && v < 0.14) continue;

                    double theta = (u * 2.0 - 1.0) * maxTheta;
                    double sx = centerX + radius * Math.Sin(theta);
                    Color c = SampleBilinear(src, sx, sy);

                    int maxC = Math.Max(c.R, Math.Max(c.G, c.B));
                    int greenVsBlue = c.G - c.B;
                    bool isGreen = (greenVsBlue > 40 && c.G > 80);
                    if (!isGreen && maxC < 108)
                    {
                        darkMask[ox, oy] = true;
                    }
                }
            }

            // Remove isolated tiny speckles (< 45 connected pixels) from darkMask before white-border dilation!
            bool[,] visSpeck = new bool[outW, outH];
            int[] sdx = { 1, -1, 0, 0 };
            int[] sdy = { 0, 0, 1, -1 };
            for (int sy0 = 0; sy0 < outH; sy0++)
            {
                for (int sx0 = 0; sx0 < outW; sx0++)
                {
                    if (!darkMask[sx0, sy0] || visSpeck[sx0, sy0]) continue;
                    List<Point> comp = new List<Point>();
                    Queue<Point> sq = new Queue<Point>();
                    sq.Enqueue(new Point(sx0, sy0));
                    visSpeck[sx0, sy0] = true;
                    while (sq.Count > 0)
                    {
                        Point p = sq.Dequeue();
                        comp.Add(p);
                        for (int d = 0; d < 4; d++)
                        {
                            int nx = p.X + sdx[d], ny = p.Y + sdy[d];
                            if (nx >= 0 && nx < outW && ny >= 0 && ny < outH && darkMask[nx, ny] && !visSpeck[nx, ny])
                            {
                                visSpeck[nx, ny] = true;
                                sq.Enqueue(new Point(nx, ny));
                            }
                        }
                    }
                    if (comp.Count < 65)
                    {
                        foreach (Point p in comp) darkMask[p.X, p.Y] = false;
                    }
                }
            }

            // Dilate darkMask by radius 11px to create the crisp white die-cut shield contour around helmet, swords & WARRIOR!
            int padR = 11;
            using (Bitmap emblem = new Bitmap(outW + padR * 2, outH + padR * 2, PixelFormat.Format32bppArgb))
            {
                int ew = emblem.Width, eh = emblem.Height;
                float[,] minDist = new float[ew, eh];
                for (int y = 0; y < eh; y++)
                    for (int x = 0; x < ew; x++)
                        minDist[x, y] = 99f;

                for (int oy = 0; oy < outH; oy++)
                {
                    for (int ox = 0; ox < outW; ox++)
                    {
                        if (!darkMask[ox, oy]) continue;
                        int cx = ox + padR, cy = oy + padR;
                        for (int dy = -padR; dy <= padR; dy++)
                        {
                            for (int dx = -padR; dx <= padR; dx++)
                            {
                                float d = (float)Math.Sqrt(dx * dx + dy * dy);
                                if (d < minDist[cx + dx, cy + dy])
                                    minDist[cx + dx, cy + dy] = d;
                            }
                        }
                    }
                }

                for (int y = 0; y < eh; y++)
                {
                    for (int x = 0; x < ew; x++)
                    {
                        float d = minDist[x, y];
                        if (d < 0.5f)
                        {
                            emblem.SetPixel(x, y, Color.FromArgb(255, 15, 16, 22)); // Deep Warrior ink
                        }
                        else if (d <= 1.4f)
                        {
                            int t = (int)(255 * (d - 0.5f) / 0.9f);
                            int val = 16 + (234 * t) / 255;
                            emblem.SetPixel(x, y, Color.FromArgb(255, val, val, Math.Min(255, val + 4)));
                        }
                        else if (d <= 9.6f)
                        {
                            emblem.SetPixel(x, y, Color.FromArgb(255, 248, 250, 255)); // Crisp white shield outline
                        }
                        else if (d <= 11.0f)
                        {
                            int a = (int)(255 * (11.0f - d) / 1.4f);
                            emblem.SetPixel(x, y, Color.FromArgb(Math.Max(0, Math.Min(255, a)), 248, 250, 255));
                        }
                    }
                }

                Bitmap trimmed = TrimTransparent(emblem, 6);
                trimmed.Save(emblemSavePath, ImageFormat.Png);
                trimmed.Dispose();
            }
        }
    }

    private static void Generate360CanTextures(string emblemPath, string texDir)
    {
        // Generate 4 seamless 2048x1024 cylindrical wrap textures + 1 shared 2048x1024 holo/metal/relief mask
        int W = 2048;
        int H = 1024;

        var flavors = new[] {
            new {
                Id = "peach",
                Title = "ĐÀO",
                SubEn = "PEACH RUSH • CARBONATED",
                Deep = Color.FromArgb(148, 16, 54),
                Base = Color.FromArgb(218, 36, 84),
                Neon = Color.FromArgb(255, 98, 138),
                DarkBar = Color.FromArgb(115, 10, 40)
            },
            new {
                Id = "grape",
                Title = "NHO",
                SubEn = "VOLT GRAPE • CARBONATED",
                Deep = Color.FromArgb(62, 12, 114),
                Base = Color.FromArgb(116, 36, 186),
                Neon = Color.FromArgb(174, 88, 248),
                DarkBar = Color.FromArgb(44, 8, 86)
            },
            new {
                Id = "kiwi",
                Title = "KIWI",
                SubEn = "VENOM KIWI • CARBONATED",
                Deep = Color.FromArgb(46, 98, 8),
                Base = Color.FromArgb(98, 168, 22),
                Neon = Color.FromArgb(156, 228, 42),
                DarkBar = Color.FromArgb(32, 74, 5)
            },
            new {
                Id = "blueberry",
                Title = "VIỆT QUẤT",
                SubEn = "FROST BLUEBERRY • CARBONATED",
                Deep = Color.FromArgb(4, 58, 124),
                Base = Color.FromArgb(10, 114, 198),
                Neon = Color.FromArgb(46, 176, 255),
                DarkBar = Color.FromArgb(4, 38, 92)
            }
        };

        using (Bitmap emblem = new Bitmap(emblemPath))
        {
            foreach (var fl in flavors)
            {
                using (Bitmap bmp = new Bitmap(W, H, PixelFormat.Format32bppArgb))
                using (Graphics g = Graphics.FromImage(bmp))
                {
                    g.SmoothingMode = SmoothingMode.HighQuality;
                    g.InterpolationMode = InterpolationMode.HighQualityBicubic;
                    g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;

                    // 1. Rich metallic base fill
                    using (LinearGradientBrush bgBrush = new LinearGradientBrush(
                        new Point(0, 0), new Point(0, H), fl.Base, fl.Deep))
                    {
                        g.FillRectangle(bgBrush, 0, 0, W, H);
                    }

                    // 2. Seamless repeating diagonal capsule speed-stripes (period = 256px divides 2048 evenly -> ZERO UV SEAM!)
                    using (Pen darkStripe = new Pen(fl.DarkBar, 38f))
                    using (Pen neonStripe = new Pen(fl.Neon, 32f))
                    using (Pen midStripe = new Pen(fl.Base, 26f))
                    {
                        darkStripe.StartCap = LineCap.Round; darkStripe.EndCap = LineCap.Round;
                        neonStripe.StartCap = LineCap.Round; neonStripe.EndCap = LineCap.Round;
                        midStripe.StartCap = LineCap.Round;  midStripe.EndCap = LineCap.Round;

                        for (int sx = -H; sx < W + H; sx += 128)
                        {
                            g.DrawLine(darkStripe, sx, H + 40, sx + H + 80, -40);
                            g.DrawLine(neonStripe, sx + 44, H + 40, sx + 44 + H + 80, -40);
                            g.DrawLine(midStripe,  sx + 86, H + 40, sx + 86 + H + 80, -40);
                        }
                    }

                    // 3. Silver brushed aluminum middle waistband (y = 330..645) with angled wave cutouts
                    using (GraphicsPath silverBand = new GraphicsPath())
                    {
                        silverBand.AddPolygon(new PointF[] {
                            new PointF(0, 345),
                            new PointF(W, 345),
                            new PointF(W, 615),
                            new PointF(0, 615)
                        });
                        using (LinearGradientBrush sbBrush = new LinearGradientBrush(
                            new Point(0, 330), new Point(0, 630),
                            Color.FromArgb(245, 247, 250), Color.FromArgb(212, 217, 226)))
                        {
                            g.FillPath(sbBrush, silverBand);
                        }
                    }

                    // Subtle diagonal light-silver speed stripes inside silver band (seamless period 128)
                    using (Pen silverStripe = new Pen(Color.FromArgb(95, 255, 255, 255), 22f))
                    {
                        for (int sx = -640; sx < W + 640; sx += 128)
                        {
                            g.DrawLine(silverStripe, sx, 625, sx + 290, 335);
                        }
                    }

                    // Lower ascending diagonal flavor capsules cutting into silver band on Front (center x = 512) & Back (center x = 1536)
                    int[] centers = new int[] { 512, 1536 };
                    foreach (int cx in centers)
                    {
                        using (Pen pNeon = new Pen(fl.Neon, 42f))
                        using (Pen pBase = new Pen(fl.Base, 44f))
                        using (Pen pDark = new Pen(fl.DarkBar, 38f))
                        {
                            pNeon.StartCap = LineCap.Round; pNeon.EndCap = LineCap.Round;
                            pBase.StartCap = LineCap.Round; pBase.EndCap = LineCap.Round;
                            pDark.StartCap = LineCap.Round; pDark.EndCap = LineCap.Round;

                            g.DrawLine(pDark, cx - 320, 790, cx - 90, 560);
                            g.DrawLine(pBase, cx - 230, 820, cx + 80, 515);
                            g.DrawLine(pNeon, cx - 140, 830, cx + 210, 490);
                            g.DrawLine(pDark, cx - 30,  860, cx + 275, 555);
                            g.DrawLine(pNeon, cx + 60,  890, cx + 315, 635);
                        }
                    }

                    // Tech concentric dotted target circles (just like original cans!)
                    DrawTechTarget(g, 335, 928, 30);
                    DrawTechTarget(g, 695, 505, 26);
                    DrawTechTarget(g, 585, 625, 16);
                    DrawTechTarget(g, 255, 608, 15);
                    DrawTechTarget(g, 765, 938, 18);

                    // 4. FRONT FACE GRAPHICS (Centered at x = 512 -> UV = 0.25)
                    int fCx = 512;
                    // Vertical metallic center slot notch below pill
                    using (SolidBrush notchB = new SolidBrush(Color.FromArgb(140, 90, 96, 110)))
                    {
                        g.FillRectangle(notchB, fCx - 8, 506, 16, 66);
                    }

                    // Draw authentic unwrapped Warrior Horned Helmet + Dual Swords + WARRIOR emblem!
                    int embW = 540;
                    int embH = (int)Math.Round(embW * ((double)emblem.Height / emblem.Width));
                    g.DrawImage(emblem, new Rectangle(fCx - embW / 2, 72, embW, embH));

                    // Rounded capsule pill: "NƯỚC TĂNG LỰC"
                    RectangleF pillRect = new RectangleF(fCx - 205, 452, 410, 48);
                    using (GraphicsPath pillPath = RoundedRect(pillRect, 24f))
                    using (SolidBrush pillBrush = new SolidBrush(fl.Base))
                    using (Font pillFont = new Font("Arial", 22f, FontStyle.Bold, GraphicsUnit.Pixel))
                    {
                        g.FillPath(pillBrush, pillPath);
                        StringFormat sf = new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center };
                        g.DrawString("NƯỚC TĂNG LỰC", pillFont, Brushes.White, pillRect, sf);
                    }

                    // Flavor Title ("VỊ" + "ĐÀO / NHO / KIWI / VIỆT QUẤT")
                    using (Font viFont = new Font("Arial", 44f, FontStyle.Bold, GraphicsUnit.Pixel))
                    {
                        float mainSize = fl.Id == "blueberry" ? 76f : 108f;
                        using (Font flavorFont = new Font("Arial Black", mainSize, FontStyle.Bold, GraphicsUnit.Pixel))
                        {
                            StringFormat sfC = new StringFormat { Alignment = StringAlignment.Center };
                            // Subtle dark offset shadow for legibility
                            using (SolidBrush shBrush = new SolidBrush(Color.FromArgb(150, 0, 0, 0)))
                            {
                                g.DrawString("VỊ", viFont, shBrush, fCx - 95 + 3, 646 + 3);
                                g.DrawString(fl.Title, flavorFont, shBrush, fCx + 4, 688 + 4, sfC);
                            }
                            g.DrawString("VỊ", viFont, Brushes.White, fCx - 95, 646);
                            g.DrawString(fl.Title, flavorFont, Brushes.White, fCx, 688, sfC);
                        }
                    }

                    // Slanted silver trapezoid plaque: "VITAMIN B3, B6, B12"
                    PointF[] vitPoly = new PointF[] {
                        new PointF(fCx - 195, 832),
                        new PointF(fCx + 208, 832),
                        new PointF(fCx + 190, 876),
                        new PointF(fCx - 208, 876)
                    };
                    using (SolidBrush vitBg = new SolidBrush(Color.FromArgb(242, 244, 248)))
                    using (Font vitFont = new Font("Arial", 23f, FontStyle.Bold, GraphicsUnit.Pixel))
                    using (SolidBrush vitText = new SolidBrush(Color.FromArgb(24, 26, 34)))
                    {
                        g.FillPolygon(vitBg, vitPoly);
                        StringFormat sf = new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center };
                        g.DrawString("VITAMIN B3, B6, B12", vitFont, vitText, new RectangleF(fCx - 200, 832, 400, 44), sf);
                    }

                    // 5. BACK FACE NUTRITION & TCP VIETNAM PACKAGING PANEL (Centered at x = 1536 -> UV = 0.75)
                    DrawBackNutritionPanel(g, 1536, fl.Title, fl.SubEn, fl.Base, fl.Neon);

                    bmp.Save(Path.Combine(texDir, "can_wrap_" + fl.Id + ".png"), ImageFormat.Png);
                }
            }

            // 6. Generate 2048x1024 Holographic Foil (R), Brushed Silver (G), Embossed Relief (B) Mask
            using (Bitmap mask = new Bitmap(W, H, PixelFormat.Format32bppArgb))
            using (Graphics gm = Graphics.FromImage(mask))
            {
                gm.SmoothingMode = SmoothingMode.HighQuality;
                gm.Clear(Color.FromArgb(255, 45, 30, 128)); // Base satin foil

                // R-channel bright holographic diagonal stripes (seamless period 128)
                using (Pen holoPen = new Pen(Color.FromArgb(255, 245, 40, 175), 34f))
                {
                    for (int sx = -H; sx < W + H; sx += 128)
                        gm.DrawLine(holoPen, sx + 44, H + 40, sx + 44 + H + 80, -40);
                }

                // G-channel raw brushed aluminum waistband
                using (SolidBrush metalBrush = new SolidBrush(Color.FromArgb(255, 95, 245, 135)))
                {
                    gm.FillRectangle(metalBrush, 0, 345, W, 270);
                }

                // High-holo & embossed relief around Front Emblem & Back Panel Border
                using (Pen reliefPen = new Pen(Color.FromArgb(255, 255, 220, 255), 8f))
                {
                    gm.DrawRectangle(reliefPen, 1536 - 275, 105, 550, 810);
                    gm.DrawEllipse(reliefPen, 512 - 250, 90, 500, 360);
                }

                mask.Save(Path.Combine(texDir, "can_holo_mask.png"), ImageFormat.Png);
            }
        }
    }

    private static void DrawTechTarget(Graphics g, float cx, float cy, float r)
    {
        using (Pen p1 = new Pen(Color.FromArgb(215, 255, 255, 255), 3f))
        using (Pen p2 = new Pen(Color.FromArgb(180, 255, 255, 255), 2f))
        {
            p1.DashStyle = DashStyle.Dot;
            g.DrawEllipse(p1, cx - r, cy - r, r * 2, r * 2);
            g.DrawEllipse(p2, cx - r * 0.42f, cy - r * 0.42f, r * 0.84f, r * 0.84f);
        }
    }

    private static void DrawBackNutritionPanel(Graphics g, int cx, string flavorVi, string subEn, Color accent, Color neon)
    {
        RectangleF panel = new RectangleF(cx - 270, 96, 540, 830);
        using (GraphicsPath path = RoundedRect(panel, 20f))
        using (SolidBrush darkCard = new SolidBrush(Color.FromArgb(236, 12, 14, 20)))
        using (Pen borderPen = new Pen(Color.FromArgb(235, 240, 244, 252), 4f))
        {
            g.FillPath(darkCard, path);
            g.DrawPath(borderPen, path);
        }

        // Top Accent Header Bar
        using (SolidBrush hdrB = new SolidBrush(accent))
        {
            g.FillRectangle(hdrB, cx - 252, 114, 504, 62);
        }

        using (Font fHdr = new Font("Arial Black", 24f, FontStyle.Bold, GraphicsUnit.Pixel))
        using (Font fSub = new Font("Arial", 16f, FontStyle.Bold, GraphicsUnit.Pixel))
        using (Font fRow = new Font("Arial", 20f, FontStyle.Regular, GraphicsUnit.Pixel))
        using (Font fRowB = new Font("Arial", 20f, FontStyle.Bold, GraphicsUnit.Pixel))
        using (Font fSmall = new Font("Arial", 15f, FontStyle.Regular, GraphicsUnit.Pixel))
        using (Pen linePen = new Pen(Color.FromArgb(80, 255, 255, 255), 1.5f))
        using (Pen thickPen = new Pen(Color.FromArgb(210, 255, 255, 255), 3.5f))
        {
            StringFormat sfC = new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center };
            g.DrawString("WARRIOR® • VỊ " + flavorVi, fHdr, Brushes.White, new RectangleF(cx - 250, 116, 500, 36), sfC);
            g.DrawString(subEn, fSub, Brushes.White, new RectangleF(cx - 250, 149, 500, 24), sfC);

            int left = cx - 242;
            int right = cx + 242;
            int y = 194;

            g.DrawString("THÔNG TIN DINH DƯỠNG / NUTRITION FACTS", fRowB, Brushes.White, left, y);
            y += 28;
            g.DrawString("Khẩu phần: 1 lon nhôm ướp lạnh (325 ml)", fSmall, Brushes.LightGray, left, y);
            y += 26;
            g.DrawLine(thickPen, left, y, right, y);
            y += 14;

            string[][] rows = new string[][] {
                new string[] { "Năng lượng (Energy)", "150 kcal" },
                new string[] { "Carbohydrate / Đường tổng", "37.0 g" },
                new string[] { "Taurine (Tăng sức bền)", "800 mg" },
                new string[] { "Caffeine (Tỉnh táo tức thì)", "65 mg" },
                new string[] { "Inositol", "50 mg" },
                new string[] { "Vitamin B3 (Niacin)", "16.0 mg (100%)" },
                new string[] { "Vitamin B6 (Pyridoxine)", "2.0 mg (143%)" },
                new string[] { "Vitamin B12 (Cobalamin)", "2.5 µg (100%)" },
                new string[] { "Chiết xuất Nhân Sâm Hàn Quốc", "Chuẩn TCP" }
            };

            StringFormat sfR = new StringFormat { Alignment = StringAlignment.Far };
            for (int i = 0; i < rows.Length; i++)
            {
                bool isVit = i >= 5 && i <= 7;
                Brush txtB = isVit ? new SolidBrush(neon) : Brushes.White;
                g.DrawString(rows[i][0], isVit ? fRowB : fRow, txtB, left, y);
                g.DrawString(rows[i][1], fRowB, txtB, right, y, sfR);
                if (isVit) txtB.Dispose();
                y += 33;
                g.DrawLine(linePen, left, y, right, y);
                y += 9;
            }

            y += 6;
            g.DrawLine(thickPen, left, y, right, y);
            y += 14;

            // TCP Vietnam Info + Barcode
            g.DrawString("Sản phẩm của Tập đoàn TCP (T.C. Pharmaceutical)", fSmall, Brushes.White, left, y);
            g.DrawString("Phân phối chính hãng: Công ty TNHH TCP Việt Nam", fSmall, Brushes.LightGray, left, y + 22);
            g.DrawString("❄ NGON HƠN KHI UỐNG LẠNH • BẬT NẮP BÙNG NĂNG LƯỢNG", fSub, Brushes.White, left, y + 50);

            // Crisp Barcode Box on Bottom
            Rectangle bcBox = new Rectangle(left, y + 84, 320, 74);
            g.FillRectangle(Brushes.White, bcBox);
            Random rng = new Random(8936012);
            int bx = bcBox.X + 14;
            while (bx < bcBox.Right - 16)
            {
                int bw = rng.Next(2, 6);
                g.FillRectangle(Brushes.Black, bx, bcBox.Y + 8, bw, 46);
                bx += bw + rng.Next(2, 5);
            }
            g.DrawString("8 936012 343250", fSub, Brushes.Black, bcBox.X + 68, bcBox.Y + 53);

            // 325ml & Recyclable Aluminum Badge on Bottom Right
            RectangleF volBox = new RectangleF(bcBox.Right + 16, y + 84, 168, 74);
            using (Pen neonPen = new Pen(neon, 2.5f))
            {
                g.DrawRectangle(neonPen, volBox.X, volBox.Y, volBox.Width, volBox.Height);
                g.DrawString("325 ML", fHdr, Brushes.White, new RectangleF(volBox.X, volBox.Y + 6, volBox.Width, 34), sfC);
                g.DrawString("♻ ALU 100%", fSub, Brushes.LightGray, new RectangleF(volBox.X, volBox.Y + 40, volBox.Width, 26), sfC);
            }
        }
    }

    private static GraphicsPath RoundedRect(RectangleF bounds, float radius)
    {
        float d = radius * 2f;
        GraphicsPath path = new GraphicsPath();
        path.AddArc(bounds.X, bounds.Y, d, d, 180, 90);
        path.AddArc(bounds.Right - d, bounds.Y, d, d, 270, 90);
        path.AddArc(bounds.Right - d, bounds.Bottom - d, d, d, 0, 90);
        path.AddArc(bounds.X, bounds.Bottom - d, d, d, 90, 90);
        path.CloseFigure();
        return path;
    }

    private static Color SampleBilinear(Bitmap bmp, double x, double y)
    {
        int x0 = Math.Max(0, Math.Min(bmp.Width - 1, (int)Math.Floor(x)));
        int y0 = Math.Max(0, Math.Min(bmp.Height - 1, (int)Math.Floor(y)));
        int x1 = Math.Min(bmp.Width - 1, x0 + 1);
        int y1 = Math.Min(bmp.Height - 1, y0 + 1);
        double fx = x - Math.Floor(x);
        double fy = y - Math.Floor(y);
        Color c00 = bmp.GetPixel(x0, y0), c10 = bmp.GetPixel(x1, y0), c01 = bmp.GetPixel(x0, y1), c11 = bmp.GetPixel(x1, y1);
        int r = (int)Math.Round((c00.R * (1 - fx) + c10.R * fx) * (1 - fy) + (c01.R * (1 - fx) + c11.R * fx) * fy);
        int gr = (int)Math.Round((c00.G * (1 - fx) + c10.G * fx) * (1 - fy) + (c01.G * (1 - fx) + c11.G * fx) * fy);
        int b = (int)Math.Round((c00.B * (1 - fx) + c10.B * fx) * (1 - fy) + (c01.B * (1 - fx) + c11.B * fx) * fy);
        return Color.FromArgb(255, Math.Max(0, Math.Min(255, r)), Math.Max(0, Math.Min(255, gr)), Math.Max(0, Math.Min(255, b)));
    }

    private static void RemoveWhiteCanBackdrop(Bitmap bmp)
    {
        int w = bmp.Width, h = bmp.Height;
        Rectangle rect = new Rectangle(0, 0, w, h);
        BitmapData data = bmp.LockBits(rect, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
        int stride = data.Stride;
        byte[] buf = new byte[stride * h];
        Marshal.Copy(data.Scan0, buf, 0, buf.Length);

        bool[] bg = new bool[w * h];
        Queue<int> q = new Queue<int>();
        for (int x = 0; x < w; x++) { bg[x] = true; q.Enqueue(x); int p2 = (h - 1) * w + x; bg[p2] = true; q.Enqueue(p2); }
        for (int y = 0; y < h; y++) { int p1 = y * w; if (!bg[p1]) { bg[p1] = true; q.Enqueue(p1); } int p2 = y * w + (w - 1); if (!bg[p2]) { bg[p2] = true; q.Enqueue(p2); } }

        int[] dxs = { 1, -1, 0, 0 };
        int[] dys = { 0, 0, 1, -1 };
        while (q.Count > 0)
        {
            int cur = q.Dequeue();
            int cx = cur % w, cy = cur / w;
            for (int d = 0; d < 4; d++)
            {
                int nx = cx + dxs[d], ny = cy + dys[d];
                if (nx < 0 || nx >= w || ny < 0 || ny >= h) continue;
                int np = ny * w + nx;
                if (bg[np]) continue;
                int idx = ny * stride + nx * 4;
                int b = buf[idx], g = buf[idx + 1], r = buf[idx + 2];
                int chroma = Math.Max(r, Math.Max(g, b)) - Math.Min(r, Math.Min(g, b));
                if ((r > 224 && g > 224 && b > 222 && chroma < 14) || (ny > (int)(h * 0.88) && r > 175 && chroma < 14))
                {
                    bg[np] = true;
                    q.Enqueue(np);
                }
            }
        }
        for (int i = 0; i < w * h; i++) if (bg[i]) buf[i * 4 + 3] = 0;
        Marshal.Copy(buf, 0, data.Scan0, buf.Length);
        bmp.UnlockBits(data);
    }

    private static Bitmap TrimTransparent(Bitmap bmp, int pad)
    {
        int w = bmp.Width, h = bmp.Height;
        int minX = w, minY = h, maxX = 0, maxY = 0;
        Rectangle rect = new Rectangle(0, 0, w, h);
        BitmapData data = bmp.LockBits(rect, ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
        int stride = data.Stride;
        byte[] buf = new byte[stride * h];
        Marshal.Copy(data.Scan0, buf, 0, buf.Length);
        bmp.UnlockBits(data);

        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x++)
                if (buf[y * stride + x * 4 + 3] > 20)
                {
                    if (x < minX) minX = x; if (x > maxX) maxX = x;
                    if (y < minY) minY = y; if (y > maxY) maxY = y;
                }

        if (maxX < minX) return new Bitmap(bmp);
        minX = Math.Max(0, minX - pad); minY = Math.Max(0, minY - pad);
        maxX = Math.Min(w - 1, maxX + pad); maxY = Math.Min(h - 1, maxY + pad);
        int nw = maxX - minX + 1, nh = maxY - minY + 1;
        Bitmap res = new Bitmap(nw, nh, PixelFormat.Format32bppArgb);
        using (Graphics g = Graphics.FromImage(res))
            g.DrawImage(bmp, new Rectangle(0, 0, nw, nh), new Rectangle(minX, minY, nw, nh), GraphicsUnit.Pixel);
        return res;
    }
}
"@

Add-Type -TypeDefinition $code -ReferencedAssemblies System.Drawing
[WarriorAssetPipeline]::ProcessAll("d:\AICUOIKY\mascot_4_vi.png", "d:\AICUOIKY\Gemini_Generated_Image_fe03eed0cc6329d3.png", "d:\AICUOIKY\public\assets")
Get-ChildItem "d:\AICUOIKY\public\assets" -Recurse -File | Select-Object FullName, Length
