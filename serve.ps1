param(
    [int]$Port = 8080,
    [string]$Root = "d:\AICUOIKY"
)

$serverCode = @"
using System;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Text;
using System.Threading;

public class ReliableStaticServer
{
    private static readonly Dictionary<string, string> MimeTypes = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
    {
        { ".html", "text/html; charset=utf-8" },
        { ".css",  "text/css; charset=utf-8" },
        { ".js",   "application/javascript; charset=utf-8" },
        { ".mjs",  "application/javascript; charset=utf-8" },
        { ".json", "application/json; charset=utf-8" },
        { ".png",  "image/png" },
        { ".jpg",  "image/jpeg" },
        { ".jpeg", "image/jpeg" },
        { ".webp", "image/webp" },
        { ".svg",  "image/svg+xml" },
        { ".ico",  "image/x-icon" },
        { ".woff2","font/woff2" }
    };

    public static void Run(int port, string root)
    {
        // Try kernel-backed multi-threaded HttpListener first (zero TCP RST, full HTTP/1.1 Keep-Alive!)
        try
        {
            HttpListener http = new HttpListener();
            http.Prefixes.Add("http://localhost:" + port + "/");
            http.Start();
            Console.WriteLine("WARRIOR 3D HttpListener Server running at http://localhost:" + port + " (Root: " + root + ")");
            while (http.IsListening)
            {
                HttpListenerContext ctx = http.GetContext();
                ThreadPool.QueueUserWorkItem(_ => HandleHttpContext(ctx, root));
            }
            return;
        }
        catch (Exception ex)
        {
            Console.WriteLine("HttpListener fallback to MultiThreaded TcpServer: " + ex.Message);
        }

        // Fallback: Multi-threaded TcpListener with proper SocketShutdown.Send (Graceful FIN, zero RST!)
        TcpListener tcp = new TcpListener(IPAddress.Loopback, port);
        tcp.Start(256);
        Console.WriteLine("WARRIOR 3D MultiThreaded TcpServer running at http://localhost:" + port + " (Root: " + root + ")");
        while (true)
        {
            TcpClient client = tcp.AcceptTcpClient();
            ThreadPool.QueueUserWorkItem(_ => HandleTcpClient(client, root));
        }
    }

    private static string ResolveFile(string root, string urlPath)
    {
        if (string.IsNullOrEmpty(urlPath) || urlPath == "/") urlPath = "/index.html";
        string clean = Uri.UnescapeDataString(urlPath.Split('?')[0]).TrimStart('/').Replace('/', Path.DirectorySeparatorChar);
        string c1 = Path.Combine(root, clean);
        if (File.Exists(c1)) return c1;
        string c2 = Path.Combine(Path.Combine(root, "public"), clean);
        if (File.Exists(c2)) return c2;
        return null;
    }

    private static void HandleHttpContext(HttpListenerContext ctx, string root)
    {
        try
        {
            string file = ResolveFile(root, ctx.Request.Url.AbsolutePath);
            ctx.Response.AddHeader("Access-Control-Allow-Origin", "*");
            ctx.Response.AddHeader("Cache-Control", "no-cache");
            if (file != null)
            {
                string ext = Path.GetExtension(file);
                string mime;
                if (!MimeTypes.TryGetValue(ext, out mime)) mime = "application/octet-stream";
                byte[] bytes = File.ReadAllBytes(file);
                ctx.Response.ContentType = mime;
                ctx.Response.ContentLength64 = bytes.Length;
                ctx.Response.StatusCode = 200;
                ctx.Response.OutputStream.Write(bytes, 0, bytes.Length);
            }
            else
            {
                byte[] nf = Encoding.UTF8.GetBytes("404 Not Found");
                ctx.Response.StatusCode = 404;
                ctx.Response.ContentType = "text/plain; charset=utf-8";
                ctx.Response.ContentLength64 = nf.Length;
                ctx.Response.OutputStream.Write(nf, 0, nf.Length);
            }
        }
        catch { }
        finally
        {
            try { ctx.Response.Close(); } catch { }
        }
    }

    private static void HandleTcpClient(TcpClient client, string root)
    {
        try
        {
            client.NoDelay = true;
            NetworkStream ns = client.GetStream();
            ns.ReadTimeout = 5000;
            ns.WriteTimeout = 15000;

            // Read full HTTP header block (\r\n\r\n) so zero unread bytes remain in receive buffer!
            byte[] reqBuf = new byte[8192];
            int totalRead = 0;
            while (totalRead < reqBuf.Length)
            {
                int r = ns.Read(reqBuf, totalRead, reqBuf.Length - totalRead);
                if (r <= 0) break;
                totalRead += r;
                string s = Encoding.ASCII.GetString(reqBuf, 0, totalRead);
                if (s.Contains("\r\n\r\n")) break;
            }
            if (totalRead == 0) return;

            string reqText = Encoding.ASCII.GetString(reqBuf, 0, totalRead);
            string firstLine = reqText.Split(new[] { "\r\n" }, StringSplitOptions.None)[0];
            string[] parts = firstLine.Split(' ');
            string rawUrl = parts.Length >= 2 ? parts[1] : "/";

            string file = ResolveFile(root, rawUrl);
            if (file != null)
            {
                string ext = Path.GetExtension(file);
                string mime;
                if (!MimeTypes.TryGetValue(ext, out mime)) mime = "application/octet-stream";
                byte[] body = File.ReadAllBytes(file);
                string hdr = "HTTP/1.1 200 OK\r\nContent-Type: " + mime + "\r\nContent-Length: " + body.Length + "\r\nAccess-Control-Allow-Origin: *\r\nCache-Control: no-cache\r\nConnection: close\r\n\r\n";
                byte[] hdrBytes = Encoding.ASCII.GetBytes(hdr);
                ns.Write(hdrBytes, 0, hdrBytes.Length);
                ns.Write(body, 0, body.Length);
            }
            else
            {
                byte[] nf = Encoding.UTF8.GetBytes("404 Not Found");
                string hdr = "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: " + nf.Length + "\r\nConnection: close\r\n\r\n";
                byte[] hdrBytes = Encoding.ASCII.GetBytes(hdr);
                ns.Write(hdrBytes, 0, hdrBytes.Length);
                ns.Write(nf, 0, nf.Length);
            }
            ns.Flush();
            try { client.Client.Shutdown(SocketShutdown.Send); } catch { }
        }
        catch { }
        finally
        {
            try { client.Close(); } catch { }
        }
    }
}
"@

Add-Type -TypeDefinition $serverCode
[ReliableStaticServer]::Run($Port, $Root)
