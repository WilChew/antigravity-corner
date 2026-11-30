# Antigravity Usage - Custom-Painted Windows Floating Status Capsule & Vector Logo
# Zero external dependencies: anti-aliased .NET WinForms + GDI+ custom rendering.
# Features: High-DPI Per-Monitor V2, Click-to-Toggle Mini Flyout Card, Edge Docking, Fine-Grained Phases.

$script:singleMutex = New-Object System.Threading.Mutex($false, "Local\AntigravityUsageFloatingBar")
$script:hasMutex = $false
try {
    $script:hasMutex = $script:singleMutex.WaitOne(0, $false)
} catch [System.Threading.AbandonedMutexException] {
    $script:hasMutex = $true
}
if (-not $script:hasMutex) { exit 0 }

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

Add-Type -ReferencedAssemblies @("System.Windows.Forms", "System.Drawing") -TypeDefinition @"
using System;
using System.Drawing;
using System.Runtime.InteropServices;
using System.Windows.Forms;
public class AgPulseWin32 {
    [DllImport("kernel32.dll")]
    public static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")]
    public static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);
    [DllImport("user32.dll")]
    public static extern bool SetProcessDpiAwarenessContext(IntPtr dpiFlag);
    [DllImport("user32.dll")]
    public static extern uint GetDpiForWindow(IntPtr hWnd);

    [StructLayout(LayoutKind.Sequential)]
    public struct POINT { public int x; public int y; }
    [StructLayout(LayoutKind.Sequential)]
    public struct SIZE { public int cx; public int cy; }
    [StructLayout(LayoutKind.Sequential, Pack = 1)]
    public struct BLENDFUNCTION {
        public byte BlendOp;
        public byte BlendFlags;
        public byte SourceConstantAlpha;
        public byte AlphaFormat;
    }

    [DllImport("user32.dll", SetLastError = true)]
    public static extern IntPtr GetDC(IntPtr hWnd);
    [DllImport("user32.dll")]
    public static extern int ReleaseDC(IntPtr hWnd, IntPtr hDC);
    [DllImport("gdi32.dll", SetLastError = true)]
    public static extern IntPtr CreateCompatibleDC(IntPtr hDC);
    [DllImport("gdi32.dll")]
    public static extern bool DeleteDC(IntPtr hdc);
    [DllImport("gdi32.dll")]
    public static extern IntPtr SelectObject(IntPtr hDC, IntPtr hObject);
    [DllImport("gdi32.dll")]
    public static extern bool DeleteObject(IntPtr hObject);
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool UpdateLayeredWindow(
        IntPtr hwnd, IntPtr hdcDst, ref POINT pptDst, ref SIZE psize,
        IntPtr hdcSrc, ref POINT pptSrc, int crKey, ref BLENDFUNCTION pblend, int dwFlags);
}
public class AgCapsuleForm : Form {
    protected override CreateParams CreateParams {
        get {
            CreateParams cp = base.CreateParams;
            cp.ExStyle |= 0x80000; // WS_EX_LAYERED
            cp.ExStyle |= 0x80;    // WS_EX_TOOLWINDOW
            return cp;
        }
    }
    public AgCapsuleForm() {
        this.DoubleBuffered = true;
        this.AutoScaleMode = AutoScaleMode.None;
    }
    public void SetBitmap(Bitmap bitmap, byte opacity) {
        if (!this.IsHandleCreated || bitmap == null) return;
        IntPtr screenDc = AgPulseWin32.GetDC(IntPtr.Zero);
        IntPtr memDc = AgPulseWin32.CreateCompatibleDC(screenDc);
        IntPtr hBitmap = IntPtr.Zero;
        IntPtr oldBitmap = IntPtr.Zero;
        try {
            hBitmap = bitmap.GetHbitmap(Color.FromArgb(0));
            oldBitmap = AgPulseWin32.SelectObject(memDc, hBitmap);
            var size = new AgPulseWin32.SIZE { cx = bitmap.Width, cy = bitmap.Height };
            var src = new AgPulseWin32.POINT { x = 0, y = 0 };
            var dst = new AgPulseWin32.POINT { x = this.Left, y = this.Top };
            var blend = new AgPulseWin32.BLENDFUNCTION {
                BlendOp = 0, // AC_SRC_OVER
                BlendFlags = 0,
                SourceConstantAlpha = opacity,
                AlphaFormat = 1 // AC_SRC_ALPHA
            };
            AgPulseWin32.UpdateLayeredWindow(this.Handle, screenDc, ref dst, ref size, memDc, ref src, 0, ref blend, 2);
        } finally {
            AgPulseWin32.ReleaseDC(IntPtr.Zero, screenDc);
            if (hBitmap != IntPtr.Zero) {
                AgPulseWin32.SelectObject(memDc, oldBitmap);
                AgPulseWin32.DeleteObject(hBitmap);
            }
            AgPulseWin32.DeleteDC(memDc);
        }
    }
}
public class AgFlyoutForm : Form {
    protected override CreateParams CreateParams {
        get {
            CreateParams cp = base.CreateParams;
            cp.ExStyle |= 0x80000;    // WS_EX_LAYERED
            cp.ExStyle |= 0x80;       // WS_EX_TOOLWINDOW
            cp.ExStyle |= 0x08000000; // WS_EX_NOACTIVATE (never steals focus)
            return cp;
        }
    }
    public AgFlyoutForm() {
        this.DoubleBuffered = true;
        this.AutoScaleMode = AutoScaleMode.None;
    }
    public void SetBitmap(Bitmap bitmap, byte opacity) {
        if (!this.IsHandleCreated || bitmap == null) return;
        IntPtr screenDc = AgPulseWin32.GetDC(IntPtr.Zero);
        IntPtr memDc = AgPulseWin32.CreateCompatibleDC(screenDc);
        IntPtr hBitmap = IntPtr.Zero;
        IntPtr oldBitmap = IntPtr.Zero;
        try {
            hBitmap = bitmap.GetHbitmap(Color.FromArgb(0));
            oldBitmap = AgPulseWin32.SelectObject(memDc, hBitmap);
            var size = new AgPulseWin32.SIZE { cx = bitmap.Width, cy = bitmap.Height };
            var src = new AgPulseWin32.POINT { x = 0, y = 0 };
            var dst = new AgPulseWin32.POINT { x = this.Left, y = this.Top };
            var blend = new AgPulseWin32.BLENDFUNCTION {
                BlendOp = 0,
                BlendFlags = 0,
                SourceConstantAlpha = opacity,
                AlphaFormat = 1
            };
            AgPulseWin32.UpdateLayeredWindow(this.Handle, screenDc, ref dst, ref size, memDc, ref src, 0, ref blend, 2);
        } finally {
            AgPulseWin32.ReleaseDC(IntPtr.Zero, screenDc);
            if (hBitmap != IntPtr.Zero) {
                AgPulseWin32.SelectObject(memDc, oldBitmap);
                AgPulseWin32.DeleteObject(hBitmap);
            }
            AgPulseWin32.DeleteDC(memDc);
        }
    }
}
"@

# Enable Per-Monitor V2 DPI awareness (-4)
try {
    [AgPulseWin32]::SetProcessDpiAwarenessContext([IntPtr](-4)) | Out-Null
} catch {}

function Get-CurrentDpiScale([IntPtr]$hWnd) {
    try {
        $dpi = [AgPulseWin32]::GetDpiForWindow($hWnd)
        if ($dpi -gt 0) { return [double]($dpi / 96.0) }
    } catch {}
    return 1.0
}

$consolePtr = [AgPulseWin32]::GetConsoleWindow()
if ($consolePtr -ne [IntPtr]::Zero) { [AgPulseWin32]::ShowWindow($consolePtr, 0) | Out-Null }

$StatusFile  = Join-Path $env:USERPROFILE ".gemini\antigravity\sidecar_data\antigravity-pulse\panel\data\live-status.json"
$SidecarFile = Join-Path $env:USERPROFILE ".gemini\antigravity\sidecar_data\antigravity-pulse\panel\data\active-sidecar.json"
$ConfigFile  = Join-Path $env:USERPROFILE ".gemini\antigravity\sidecar_data\antigravity-pulse\panel\data\floating-bar-config.json"
$StartupReg = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
$StartupName = "AntigravityUsageFloatingBar"

function Format-Elapsed($sec) {
    if ($null -eq $sec -or $sec -le 0) { return "" }
    $s = [int][math]::Floor($sec)
    if ($s -lt 60) { return "${s}s" }
    $m = [int][math]::Floor($s / 60)
    $r = $s % 60
    return "${m}m${r}s"
}

$cfg = @{ X = -1; Y = -1; TopMost = $true; DockEdge = "none"; IsDocked = $false }
if (Test-Path $ConfigFile) {
    try {
        $loaded = Get-Content $ConfigFile -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($null -ne $loaded.X) { $cfg.X = [int]$loaded.X }
        if ($null -ne $loaded.Y) { $cfg.Y = [int]$loaded.Y }
        if ($null -ne $loaded.TopMost) { $cfg.TopMost = [bool]$loaded.TopMost }
        if ($null -ne $loaded.DockEdge) { $cfg.DockEdge = [string]$loaded.DockEdge }
        if ($null -ne $loaded.IsDocked) { $cfg.IsDocked = [bool]$loaded.IsDocked }
    } catch {}
}

function Save-Config {
    try {
        $dir = Split-Path $ConfigFile -Parent
        if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
        $cfg | ConvertTo-Json | Set-Content -Path $ConfigFile -Encoding UTF8
    } catch {}
}

# Draw custom Antigravity Orbital-Spark vector logo onto any Graphics surface
function Draw-AntigravityLogo($g, [float]$cx, [float]$cy, [float]$size, [System.Drawing.Color]$accentColor, [float]$glowAlpha = 0.0, $ringOverride = $null) {
    $half = $size / 2.0

    # Soft status / quota halo around logo
    if ($null -ne $ringOverride) {
        $qCol = $ringOverride
        $qGlow = if ($glowAlpha -gt 0.01) { 0.75 + 0.25 * $glowAlpha } else { 1.0 }
        $aOuter = [int][math]::Min(255, 85 * $qGlow)
        $aInner = [int][math]::Min(255, 165 * $qGlow)
        $qHalo1 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($aOuter, $qCol.R, $qCol.G, $qCol.B))
        $qHalo2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($aInner, $qCol.R, $qCol.G, $qCol.B))
        $g.FillEllipse($qHalo1, $cx - $half - 5.5, $cy - $half - 5.5, $size + 11, $size + 11)
        $g.FillEllipse($qHalo2, $cx - $half - 2.2, $cy - $half - 2.2, $size + 4.4, $size + 4.4)
        $qHalo1.Dispose(); $qHalo2.Dispose()
    } elseif ($glowAlpha -gt 0.01) {
        $a1 = [int][math]::Min(255, [math]::Max(0, 70 * $glowAlpha))
        $a2 = [int][math]::Min(255, [math]::Max(0, 28 * $glowAlpha))
        $halo1 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($a2, $accentColor.R, $accentColor.G, $accentColor.B))
        $halo2 = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($a1, $accentColor.R, $accentColor.G, $accentColor.B))
        $g.FillEllipse($halo1, $cx - $half - 4, $cy - $half - 4, $size + 8, $size + 8)
        $g.FillEllipse($halo2, $cx - $half - 1.5, $cy - $half - 1.5, $size + 3, $size + 3)
        $halo1.Dispose(); $halo2.Dispose()
    }

    # Badge base
    $badgeRect = New-Object System.Drawing.RectangleF(($cx - $half), ($cy - $half), $size, $size)
    $badgeBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        $badgeRect,
        [System.Drawing.Color]::FromArgb(255, 36, 44, 66),
        [System.Drawing.Color]::FromArgb(255, 18, 22, 34),
        45.0
    )
    $g.FillEllipse($badgeBrush, $badgeRect)
    $badgeBrush.Dispose()

    $outerRingColor = if ($null -ne $ringOverride) { $ringOverride } else { [System.Drawing.Color]::FromArgb(140, 129, 140, 248) }
    $outerRingWidth = if ($null -ne $ringOverride) { [math]::Max(2.0, $size * 0.10) } else { [math]::Max(1.0, $size * 0.06) }
    $ringPen = New-Object System.Drawing.Pen $outerRingColor, $outerRingWidth
    $g.DrawEllipse($ringPen, $badgeRect)
    $ringPen.Dispose()

    # Tilted orbital ellipse
    $state = $g.Save()
    $g.TranslateTransform($cx, $cy)
    $g.RotateTransform(-24.0)
    $orbitPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(215, 96, 165, 250)), ([math]::Max(1.1, $size * 0.08))
    $ow = $size * 0.78
    $oh = $size * 0.34
    $g.DrawEllipse($orbitPen, -$ow / 2.0, -$oh / 2.0, $ow, $oh)
    $orbitPen.Dispose()
    $g.Restore($state)

    # Rising anti-gravity delta / spark
    $p1 = New-Object System.Drawing.PointF($cx, ($cy - $size * 0.28))
    $p2 = New-Object System.Drawing.PointF(($cx + $size * 0.21), ($cy + $size * 0.22))
    $p3 = New-Object System.Drawing.PointF($cx, ($cy + $size * 0.09))
    $p4 = New-Object System.Drawing.PointF(($cx - $size * 0.21), ($cy + $size * 0.22))
    $deltaPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    $deltaPath.AddPolygon([System.Drawing.PointF[]]@($p1, $p2, $p3, $p4))
    $deltaBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.PointF($cx, ($cy - $size * 0.3))),
        (New-Object System.Drawing.PointF($cx, ($cy + $size * 0.25))),
        [System.Drawing.Color]::FromArgb(255, 240, 246, 255),
        [System.Drawing.Color]::FromArgb(255, 147, 197, 253)
    )
    $g.FillPath($deltaBrush, $deltaPath)
    $deltaBrush.Dispose()
    $deltaPath.Dispose()

    # Live status core dot on bottom-right orbit
    $dotR = [math]::Max(2.5, $size * 0.16)
    $dx = $cx + $size * 0.30
    $dy = $cy + $size * 0.26
    $dotBack = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 16, 19, 28))
    $dotFill = New-Object System.Drawing.SolidBrush $accentColor
    $g.FillEllipse($dotBack, $dx - $dotR - 1, $dy - $dotR - 1, ($dotR + 1) * 2, ($dotR + 1) * 2)
    $g.FillEllipse($dotFill, $dx - $dotR, $dy - $dotR, $dotR * 2, $dotR * 2)
    $dotBack.Dispose(); $dotFill.Dispose()
}

function New-TrayLogoIcon([System.Drawing.Color]$accentColor) {
    $bmp = New-Object System.Drawing.Bitmap 32, 32
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.Clear([System.Drawing.Color]::Transparent)
    Draw-AntigravityLogo $g 15.5 15.5 27.0 $accentColor 0.0
    $g.Dispose()
    $hIcon = $bmp.GetHicon()
    return [System.Drawing.Icon]::FromHandle($hIcon)
}

$ColorActionNeeded = [System.Drawing.Color]::FromArgb(255, 245, 158, 11)  # Amber #F59E0B
$ColorRunning = [System.Drawing.Color]::FromArgb(255, 52, 211, 153)  # Emerald #34D399
$ColorIdle    = [System.Drawing.Color]::FromArgb(255, 96, 165, 250)  # Sky Blue #60A5FA
$ColorOffline = [System.Drawing.Color]::FromArgb(255, 148, 163, 184) # Slate #94A3B8

$IconActionNeeded = New-TrayLogoIcon $ColorActionNeeded
$IconRunning = New-TrayLogoIcon $ColorRunning
$IconIdle    = New-TrayLogoIcon $ColorIdle
$IconOffline = New-TrayLogoIcon $ColorOffline

# UI State
$script:statusState = "offline"
$script:statusText  = "Connecting..."
$script:accentColor = $ColorOffline
$script:quotaRingColor = $null
$script:quotaWarning   = $false
$script:pulsePhase  = 0.0
$script:dpiScale    = 1.0
$script:latestStatusData = $null
$script:flyoutVisible = $false

$script:dockEdge = if ($cfg.DockEdge) { [string]$cfg.DockEdge } else { "none" }
$script:isDocked = if ($null -ne $cfg.IsDocked) { [bool]$cfg.IsDocked } else { $false }
$script:expandedWidth  = 138
$script:expandedHeight = 36

# Main Capsule Form
$form = New-Object AgCapsuleForm
$form.Text = "Antigravity Usage"
$form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
$form.StartPosition = [System.Windows.Forms.FormStartPosition]::Manual
$form.TopMost = $cfg.TopMost
$form.ShowInTaskbar = $false
$form.Height = 36
$form.Width = 148

# Mini Flyout Card Form
$flyout = New-Object AgFlyoutForm
$flyout.Text = "Antigravity Flyout"
$flyout.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
$flyout.StartPosition = [System.Windows.Forms.FormStartPosition]::Manual
$flyout.TopMost = $true
$flyout.ShowInTaskbar = $false
$flyout.Size = New-Object System.Drawing.Size(284, 146)

# Clicking the flyout card itself closes it
$flyout.Add_MouseDown({
    param($s, $e)
    Hide-Flyout
})

$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$edgeMargin = 16
if ($cfg.X -lt $screen.Left -or ($cfg.X + $form.Width) -gt $screen.Right) {
    $cfg.X = [int]($screen.Right - $form.Width - $edgeMargin)
}
if ($cfg.Y -lt $screen.Top -or ($cfg.Y + $form.Height) -gt $screen.Bottom) {
    $cfg.Y = [int]($screen.Bottom - $form.Height - $edgeMargin)
}
$form.Location = New-Object System.Drawing.Point($cfg.X, $cfg.Y)

function Clamp-ToWorkingArea() {
    $wa = [System.Windows.Forms.Screen]::FromControl($form).WorkingArea
    $minX = $wa.Left
    $maxX = [math]::Max($minX, $wa.Right - $form.Width)
    $minY = $wa.Top
    $maxY = [math]::Max($minY, $wa.Bottom - $form.Height - 4)
    $nx = [math]::Min($maxX, [math]::Max($minX, $form.Left))
    $ny = [math]::Min($maxY, [math]::Max($minY, $form.Top))
    if ($nx -ne $form.Left -or $ny -ne $form.Top) {
        $form.Location = New-Object System.Drawing.Point([int]$nx, [int]$ny)
    }
}
Clamp-ToWorkingArea

[string[]]$script:statusLines = @("Free")

function Update-CapsuleWidth() {
    $dpi = Get-CurrentDpiScale $form.Handle
    $script:dpiScale = $dpi

    $fontStatus = New-Object System.Drawing.Font("Segoe UI Semibold", (9.5 * $dpi), [System.Drawing.FontStyle]::Regular)
    $fontTask   = New-Object System.Drawing.Font("Segoe UI Semibold", (8.5 * $dpi), [System.Drawing.FontStyle]::Regular)

    [string[]]$lines = @($script:statusLines)
    if ($lines.Count -eq 0) { [string[]]$lines = @([string]$script:statusText) }
    $isMulti = $lines.Count -ge 2
    $fontUse = if ($isMulti) { $fontTask } else { $fontStatus }

    $tmpBmp = New-Object System.Drawing.Bitmap(16, 16, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($tmpBmp)
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $sfM = New-Object System.Drawing.StringFormat
    $sfM.FormatFlags = [System.Drawing.StringFormatFlags]::NoWrap -bor [System.Drawing.StringFormatFlags]::NoClip
    $maxW = 0.0
    foreach ($ln in $lines) {
        $sz = $g.MeasureString($ln, $fontUse, 1000, $sfM)
        if ($sz.Width -gt $maxW) { $maxW = $sz.Width }
    }
    $sfM.Dispose()
    $g.Dispose()
    $tmpBmp.Dispose()
    $fontStatus.Dispose()
    $fontTask.Dispose()

    $minW = [int][math]::Round(98 * $dpi)
    $maxLimitW = [int][math]::Round(260 * $dpi)
    $desiredW = [int][math]::Max($minW, [math]::Min($maxLimitW, [math]::Ceiling($maxW) + [int][math]::Round(56 * $dpi)))
    $desiredH = if ($isMulti) { [int][math]::Round(48 * $dpi) } else { [int][math]::Round(36 * $dpi) }
    $script:expandedWidth  = $desiredW
    $script:expandedHeight = $desiredH

    $wa = [System.Windows.Forms.Screen]::FromControl($form).WorkingArea

    if ($script:isDocked -and $script:dockEdge -ne "none") {
        # Collapsed mode: shrink to edge tab
        $tabW = [int][math]::Round(22 * $dpi)
        switch ($script:dockEdge) {
            "right" {
                $ny = [math]::Max($wa.Top + 6, [math]::Min($wa.Bottom - $desiredH - 8, $form.Top))
                $form.SetBounds(($wa.Right - $tabW), $ny, $tabW, $desiredH)
            }
            "left" {
                $ny = [math]::Max($wa.Top + 6, [math]::Min($wa.Bottom - $desiredH - 8, $form.Top))
                $form.SetBounds($wa.Left, $ny, $tabW, $desiredH)
            }
            "top" {
                $tabTopW = [int][math]::Round(54 * $dpi)
                $tabTopH = [int][math]::Round(18 * $dpi)
                $nx = [math]::Max($wa.Left + 6, [math]::Min($wa.Right - $tabTopW - 6, $form.Left))
                $form.SetBounds($nx, $wa.Top, $tabTopW, $tabTopH)
            }
        }
    } else {
        # Expanded or free-floating mode
        if ($script:dockEdge -eq "right") {
            $ny = [math]::Max($wa.Top + 6, [math]::Min($wa.Bottom - $desiredH - 8, $form.Top))
            $form.SetBounds(($wa.Right - $desiredW), $ny, $desiredW, $desiredH)
        } elseif ($script:dockEdge -eq "left") {
            $ny = [math]::Max($wa.Top + 6, [math]::Min($wa.Bottom - $desiredH - 8, $form.Top))
            $form.SetBounds($wa.Left, $ny, $desiredW, $desiredH)
        } elseif ($script:dockEdge -eq "top") {
            $nx = [math]::Max($wa.Left + 6, [math]::Min($wa.Right - $desiredW - 6, $form.Left))
            $form.SetBounds($nx, $wa.Top, $desiredW, $desiredH)
        } else {
            $oldW = $form.Width
            $oldH = $form.Height
            $nearRight  = ($form.Left + ($oldW / 2)) -gt ($wa.Left + ($wa.Width / 2))
            $nearBottom = ($form.Top + ($oldH / 2)) -gt ($wa.Top + ($wa.Height / 2))
            $newX = if ($nearRight)  { $form.Left + ($oldW - $desiredW) } else { $form.Left }
            $newY = if ($nearBottom) { $form.Top  + ($oldH - $desiredH) } else { $form.Top }
            $form.SetBounds([int]$newX, [int]$newY, $desiredW, $desiredH)
            Clamp-ToWorkingArea
        }
    }
    Render-FloatingBar
}

# Render edge docked handle tab (collapsed state)
function Render-DockTab() {
    if (-not $form.IsHandleCreated) { return }
    $w = $form.Width
    $h = $form.Height
    if ($w -le 0 -or $h -le 0) { return }
    $dpi = $script:dpiScale

    $bmp = New-Object System.Drawing.Bitmap($w, $h, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::Transparent)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

    $fontArrow = New-Object System.Drawing.Font("Segoe UI Symbol", (8.0 * $dpi), [System.Drawing.FontStyle]::Bold)

    $tabPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    if ($script:dockEdge -eq "right") {
        $r = [float][math]::Min(11.0 * $dpi, ($w - 2))
        $tabPath.AddArc(1.0, 1.0, ($r * 2), ($r * 2), 180.0, 90.0)
        $tabPath.AddLine(($r + 1.0), 1.0, [float]($w), 1.0)
        $tabPath.AddLine([float]($w), 1.0, [float]($w), [float]($h - 1.0))
        $tabPath.AddLine([float]($w), [float]($h - 1.0), ($r + 1.0), [float]($h - 1.0))
        $tabPath.AddArc(1.0, [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 90.0, 90.0)
        $tabPath.CloseFigure()
    } elseif ($script:dockEdge -eq "left") {
        $r = [float][math]::Min(11.0 * $dpi, ($w - 2))
        $tabPath.AddLine(0.0, 1.0, [float]($w - $r - 1.0), 1.0)
        $tabPath.AddArc([float]($w - $r * 2 - 1.0), 1.0, ($r * 2), ($r * 2), 270.0, 90.0)
        $tabPath.AddArc([float]($w - $r * 2 - 1.0), [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 0.0, 90.0)
        $tabPath.AddLine([float]($w - $r - 1.0), [float]($h - 1.0), 0.0, [float]($h - 1.0))
        $tabPath.CloseFigure()
    } else {
        $r = [float][math]::Min(9.0 * $dpi, ($h - 2))
        $tabPath.AddLine(1.0, 0.0, [float]($w - 1.0), 0.0)
        $tabPath.AddArc([float]($w - $r * 2 - 1.0), [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 0.0, 90.0)
        $tabPath.AddArc(1.0, [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 90.0, 90.0)
        $tabPath.CloseFigure()
    }

    # Dark background
    $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.Rectangle(0, 0, $w, $h)),
        [System.Drawing.Color]::FromArgb(248, 29, 34, 48),
        [System.Drawing.Color]::FromArgb(248, 16, 19, 28),
        90.0
    )
    $g.FillPath($bgBrush, $tabPath)
    $bgBrush.Dispose()

    # Outer border with status/quota color
    $rimColor = if ($null -ne $script:quotaRingColor -and $script:quotaWarning) {
        $script:quotaRingColor
    } elseif ($script:statusState -eq "action_needed") {
        [System.Drawing.Color]::FromArgb(200, 245, 158, 11)
    } elseif ($script:statusState -eq "running") {
        [System.Drawing.Color]::FromArgb(180, 52, 211, 153)
    } else {
        [System.Drawing.Color]::FromArgb(140, 71, 85, 105)
    }
    $rimPen = New-Object System.Drawing.Pen $rimColor, (1.2 * $dpi)
    $g.DrawPath($rimPen, $tabPath)
    $rimPen.Dispose()
    $tabPath.Dispose()

    # Glowing pulse status dot on the tab
    $dotColor = if ($null -ne $script:quotaRingColor) { $script:quotaRingColor } else { $script:accentColor }
    $glowAlpha = if ($script:statusState -eq "running" -or $script:statusState -eq "action_needed") { 0.55 + 0.45 * [math]::Sin($script:pulsePhase) } else { 0.0 }
    if ($glowAlpha -gt 0.01) {
        $aHalo = [int][math]::Min(255, 90 * $glowAlpha)
        $hBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($aHalo, $dotColor.R, $dotColor.G, $dotColor.B))
        $haloSz = 12.0 * $dpi
        if ($script:dockEdge -eq "right") {
            $g.FillEllipse($hBrush, (4.0 * $dpi), [float]($h / 2.0 - 9.0 * $dpi), $haloSz, $haloSz)
        } elseif ($script:dockEdge -eq "left") {
            $g.FillEllipse($hBrush, [float]($w - 16.0 * $dpi), [float]($h / 2.0 - 9.0 * $dpi), $haloSz, $haloSz)
        } else {
            $g.FillEllipse($hBrush, [float]($w / 2.0 - 14.0 * $dpi), (3.0 * $dpi), $haloSz, $haloSz)
        }
        $hBrush.Dispose()
    }

    $dotBrush = New-Object System.Drawing.SolidBrush $dotColor
    $dotSz = 6.0 * $dpi
    if ($script:dockEdge -eq "right") {
        $g.FillEllipse($dotBrush, (7.0 * $dpi), [float]($h / 2.0 - 6.0 * $dpi), $dotSz, $dotSz)
    } elseif ($script:dockEdge -eq "left") {
        $g.FillEllipse($dotBrush, [float]($w - 13.0 * $dpi), [float]($h / 2.0 - 6.0 * $dpi), $dotSz, $dotSz)
    } else {
        $g.FillEllipse($dotBrush, [float]($w / 2.0 - 11.0 * $dpi), (6.0 * $dpi), $dotSz, $dotSz)
    }
    $dotBrush.Dispose()

    # Draw small directional indicator arrow
    $arrBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(210, 148, 163, 184))
    $sfArr = New-Object System.Drawing.StringFormat
    $sfArr.Alignment = [System.Drawing.StringAlignment]::Center
    $sfArr.LineAlignment = [System.Drawing.StringAlignment]::Center
    if ($script:dockEdge -eq "right") {
        $g.DrawString([char]0x2039, $fontArrow, $arrBrush, (New-Object System.Drawing.RectangleF((1.0 * $dpi), [float]($h / 2.0 + 1.0), (18.0 * $dpi), (14.0 * $dpi))), $sfArr)
    } elseif ($script:dockEdge -eq "left") {
        $g.DrawString([char]0x203A, $fontArrow, $arrBrush, (New-Object System.Drawing.RectangleF([float]($w - 19.0 * $dpi), [float]($h / 2.0 + 1.0), (18.0 * $dpi), (14.0 * $dpi))), $sfArr)
    } else {
        $g.DrawString([char]0x02C7, $fontArrow, $arrBrush, (New-Object System.Drawing.RectangleF([float]($w / 2.0 + 2.0 * $dpi), (1.0 * $dpi), (16.0 * $dpi), (16.0 * $dpi))), $sfArr)
    }
    $arrBrush.Dispose()
    $sfArr.Dispose()
    $fontArrow.Dispose()

    $form.SetBitmap($bmp, 248)
    $g.Dispose()
    $bmp.Dispose()
}

function Render-Capsule() {
    if (-not $form.IsHandleCreated) { return }
    $w = $form.Width
    $h = $form.Height
    if ($w -le 0 -or $h -le 0) { return }
    $dpi = $script:dpiScale

    $bmp = New-Object System.Drawing.Bitmap($w, $h, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::Transparent)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

    $fontStatus = New-Object System.Drawing.Font("Segoe UI Semibold", (9.5 * $dpi), [System.Drawing.FontStyle]::Regular)
    $fontTask   = New-Object System.Drawing.Font("Segoe UI Semibold", (8.5 * $dpi), [System.Drawing.FontStyle]::Regular)
    $fontArrow  = New-Object System.Drawing.Font("Segoe UI Symbol", (8.0 * $dpi), [System.Drawing.FontStyle]::Bold)

    # Smooth anti-aliased pill path inset by 1px
    $pillPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = [float]($h - 2)
    $pillPath.AddArc(1.0, 1.0, $d, $d, 180.0, 90.0)
    $pillPath.AddArc(([float]$w - $d - 1.0), 1.0, $d, $d, 270.0, 90.0)
    $pillPath.AddArc(([float]$w - $d - 1.0), ([float]$h - $d - 1.0), $d, $d, 0.0, 90.0)
    $pillPath.AddArc(1.0, ([float]$h - $d - 1.0), $d, $d, 90.0, 90.0)
    $pillPath.CloseFigure()

    # Rich dark gradient surface
    $bgRect = New-Object System.Drawing.Rectangle(0, 0, $w, $h)
    $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        $bgRect,
        [System.Drawing.Color]::FromArgb(245, 29, 34, 48),
        [System.Drawing.Color]::FromArgb(245, 16, 19, 28),
        90.0
    )
    $g.FillPath($bgBrush, $pillPath)
    $bgBrush.Dispose()

    # Subtle status / quota tint on left edge (logo side)
    $leftTintCol = if ($null -ne $script:quotaRingColor -and $script:quotaWarning) {
        $script:quotaRingColor
    } elseif ($script:statusState -eq "action_needed") {
        $ColorActionNeeded
    } elseif ($script:statusState -eq "running") {
        [System.Drawing.Color]::FromArgb(255, 52, 211, 153)
    } else {
        $null
    }
    if ($null -ne $leftTintCol) {
        $g.SetClip($pillPath)
        $tintBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
            (New-Object System.Drawing.Rectangle(0, 0, [int](100 * $dpi), $h)),
            [System.Drawing.Color]::FromArgb(46, $leftTintCol.R, $leftTintCol.G, $leftTintCol.B),
            [System.Drawing.Color]::FromArgb(0, $leftTintCol.R, $leftTintCol.G, $leftTintCol.B),
            0.0
        )
        $tintBrush.WrapMode = [System.Drawing.Drawing2D.WrapMode]::TileFlipXY
        $g.FillRectangle($tintBrush, 0, 0, [int](100 * $dpi), $h)
        $tintBrush.Dispose()
        $g.ResetClip()
    }

    # Subtle outer pill border
    $rimColor = if ($script:statusState -eq "action_needed") {
        [System.Drawing.Color]::FromArgb(180, 245, 158, 11)
    } elseif ($script:statusState -eq "running") {
        [System.Drawing.Color]::FromArgb(135, 52, 211, 153)
    } else {
        [System.Drawing.Color]::FromArgb(140, 71, 85, 105)
    }
    $rimPen = New-Object System.Drawing.Pen $rimColor, (1.0 * $dpi)
    $g.DrawPath($rimPen, $pillPath)
    $rimPen.Dispose()
    $pillPath.Dispose()

    # Draw custom Antigravity Orbital-Spark logo on the left
    $glow = if ($script:statusState -eq "running" -or $script:statusState -eq "action_needed") { 0.55 + 0.45 * [math]::Sin($script:pulsePhase) } else { 0.0 }
    $logoX = 20.0 * $dpi
    $logoSz = 22.0 * $dpi
    Draw-AntigravityLogo $g $logoX ($h / 2.0) $logoSz $script:accentColor $glow $script:quotaRingColor

    # Draw crisp status text
    $textColor = if ($script:statusState -eq "action_needed") {
        [System.Drawing.Color]::FromArgb(255, 254, 240, 138)
    } elseif ($script:statusState -eq "running") {
        [System.Drawing.Color]::FromArgb(255, 220, 252, 231)
    } elseif ($script:statusState -eq "idle") {
        [System.Drawing.Color]::FromArgb(255, 235, 241, 248)
    } else {
        [System.Drawing.Color]::FromArgb(255, 148, 163, 184)
    }
    $textBrush = New-Object System.Drawing.SolidBrush $textColor
    $sf = New-Object System.Drawing.StringFormat
    $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
    $sf.FormatFlags = [System.Drawing.StringFormatFlags]::NoWrap -bor [System.Drawing.StringFormatFlags]::NoClip
    $sf.Trimming = [System.Drawing.StringTrimming]::None

    [string[]]$lines = @($script:statusLines)
    if ($lines.Count -eq 0) { [string[]]$lines = @([string]$script:statusText) }
    $textLeft = 38.0 * $dpi
    $textWidth = $w - (48.0 * $dpi)

    if ($lines.Count -ge 2) {
        $topRect = New-Object System.Drawing.RectangleF($textLeft, (5.0 * $dpi), $textWidth, (19.0 * $dpi))
        $botRect = New-Object System.Drawing.RectangleF($textLeft, (24.0 * $dpi), $textWidth, (19.0 * $dpi))
        $g.DrawString($lines[0], $fontTask, $textBrush, $topRect, $sf)
        $g.DrawString($lines[1], $fontTask, $textBrush, $botRect, $sf)
    } else {
        $textRect = New-Object System.Drawing.RectangleF($textLeft, 0.0, $textWidth, [float]$h)
        $g.DrawString($lines[0], $fontStatus, $textBrush, $textRect, $sf)
    }
    $textBrush.Dispose()
    $sf.Dispose()

    # If docked & expanded, show a subtle retract arrow on the docking edge
    if ($script:dockEdge -eq "right") {
        $arrB = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(140, 148, 163, 184))
        $sfR = New-Object System.Drawing.StringFormat
        $sfR.Alignment = [System.Drawing.StringAlignment]::Center
        $sfR.LineAlignment = [System.Drawing.StringAlignment]::Center
        $g.DrawString([char]0x203A, $fontArrow, $arrB, (New-Object System.Drawing.RectangleF(($w - 18.0 * $dpi), 0.0, (14.0 * $dpi), [float]$h)), $sfR)
        $arrB.Dispose(); $sfR.Dispose()
    } elseif ($script:dockEdge -eq "left") {
        $arrB = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(140, 148, 163, 184))
        $sfL = New-Object System.Drawing.StringFormat
        $sfL.Alignment = [System.Drawing.StringAlignment]::Center
        $sfL.LineAlignment = [System.Drawing.StringAlignment]::Center
        $g.DrawString([char]0x2039, $fontArrow, $arrB, (New-Object System.Drawing.RectangleF((4.0 * $dpi), 0.0, (14.0 * $dpi), [float]$h)), $sfL)
        $arrB.Dispose(); $sfL.Dispose()
    }

    $fontStatus.Dispose()
    $fontTask.Dispose()
    $fontArrow.Dispose()

    $form.SetBitmap($bmp, 248)
    $g.Dispose()
    $bmp.Dispose()
}

function Render-FloatingBar() {
    if ($script:isDocked -and $script:dockEdge -ne "none") {
        Render-DockTab
    } else {
        Render-Capsule
    }
}

# Render Sleek Mini Flyout Card (Strictly NO monetary / currency values)
function Render-Flyout() {
    if (-not $flyout.IsHandleCreated) { return }
    $w = $flyout.Width
    $h = $flyout.Height
    if ($w -le 0 -or $h -le 0) { return }
    $dpi = $script:dpiScale

    $bmp = New-Object System.Drawing.Bitmap($w, $h, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::Transparent)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

    $r = 12.0 * $dpi
    $cardPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    $cardPath.AddArc(1.0, 1.0, ($r * 2), ($r * 2), 180.0, 90.0)
    $cardPath.AddArc([float]($w - $r * 2 - 1.0), 1.0, ($r * 2), ($r * 2), 270.0, 90.0)
    $cardPath.AddArc([float]($w - $r * 2 - 1.0), [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 0.0, 90.0)
    $cardPath.AddArc(1.0, [float]($h - $r * 2 - 1.0), ($r * 2), ($r * 2), 90.0, 90.0)
    $cardPath.CloseFigure()

    # Dark gradient background
    $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.Rectangle(0, 0, $w, $h)),
        [System.Drawing.Color]::FromArgb(250, 24, 28, 40),
        [System.Drawing.Color]::FromArgb(252, 14, 16, 24),
        90.0
    )
    $g.FillPath($bgBrush, $cardPath)
    $bgBrush.Dispose()

    # Card border
    $borderPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(180, 51, 65, 85)), (1.2 * $dpi)
    $g.DrawPath($borderPen, $cardPath)
    $borderPen.Dispose()
    $cardPath.Dispose()

    # Top specular highlight
    $hlPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 255, 255, 255)), (1.0 * $dpi)
    $g.DrawLine($hlPen, [float]($r + 4.0 * $dpi), 2.0, [float]($w - $r - 4.0 * $dpi), 2.0)
    $hlPen.Dispose()

    # Fonts
    $fontHeader = New-Object System.Drawing.Font("Segoe UI", (9.5 * $dpi), [System.Drawing.FontStyle]::Bold)
    $fontBadge  = New-Object System.Drawing.Font("Segoe UI", (7.5 * $dpi), [System.Drawing.FontStyle]::Regular)
    $fontLabel  = New-Object System.Drawing.Font("Segoe UI", (7.0 * $dpi), [System.Drawing.FontStyle]::Bold)
    $fontVal    = New-Object System.Drawing.Font("Segoe UI", (9.0 * $dpi), [System.Drawing.FontStyle]::Bold)
    $fontFocus  = New-Object System.Drawing.Font("Segoe UI", (8.5 * $dpi), [System.Drawing.FontStyle]::Regular)

    $data = $script:latestStatusData

    # 1. Header: Dot + Status / Phase text
    $dotBrush = New-Object System.Drawing.SolidBrush $script:accentColor
    $dotR = 4.0 * $dpi
    $g.FillEllipse($dotBrush, (14.0 * $dpi), (17.0 * $dpi), ($dotR * 2), ($dotR * 2))
    $dotBrush.Dispose()

    $headerText = if ($script:statusLines.Count -gt 0) { $script:statusLines[0] } else { $script:statusText }
    $headBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 241, 245, 249))
    $g.DrawString($headerText, $fontHeader, $headBrush, (26.0 * $dpi), (10.0 * $dpi))
    $headBrush.Dispose()

    # Model Badge (Right aligned)
    $modelText = if ($data -and $data.model) { [string]$data.model } else { "Antigravity" }
    if ($modelText.Length -gt 24) { $modelText = $modelText.Substring(0, 22) + ".." }
    $sfR = New-Object System.Drawing.StringFormat
    $sfR.Alignment = [System.Drawing.StringAlignment]::Far
    $sfR.LineAlignment = [System.Drawing.StringAlignment]::Center
    $modelBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(210, 148, 163, 184))
    $modelRect = New-Object System.Drawing.RectangleF((140.0 * $dpi), (10.0 * $dpi), ($w - 154.0 * $dpi), (20.0 * $dpi))
    $g.DrawString($modelText, $fontBadge, $modelBrush, $modelRect, $sfR)
    $modelBrush.Dispose(); $sfR.Dispose()

    # Horizontal Divider 1
    $divPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(80, 51, 65, 85)), (1.0 * $dpi)
    $g.DrawLine($divPen, (12.0 * $dpi), (36.0 * $dpi), ($w - 12.0 * $dpi), (36.0 * $dpi))

    # 2. Focus / Task Row
    $lblBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(200, 100, 116, 139))
    $g.DrawString("FOCUS", $fontLabel, $lblBrush, (14.0 * $dpi), (41.0 * $dpi))

    $focusText = "Idle"
    if ($data) {
        if ($data.focus) { $focusText = [string]$data.focus }
        elseif ($data.taskTitle) { $focusText = [string]$data.taskTitle }
        elseif ($data.runningTasks -and $data.runningTasks.Count -gt 0 -and $data.runningTasks[0].focus) {
            $focusText = [string]$data.runningTasks[0].focus
        } elseif ($data.project -and $data.project.name) {
            $focusText = [string]$data.project.name
        }
    }
    $focusBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 226, 232, 240))
    $sfEllipsis = New-Object System.Drawing.StringFormat
    $sfEllipsis.Trimming = [System.Drawing.StringTrimming]::EllipsisCharacter
    $sfEllipsis.FormatFlags = [System.Drawing.StringFormatFlags]::NoWrap
    $focusRect = New-Object System.Drawing.RectangleF((14.0 * $dpi), (54.0 * $dpi), ($w - 28.0 * $dpi), (18.0 * $dpi))
    $g.DrawString($focusText, $fontFocus, $focusBrush, $focusRect, $sfEllipsis)
    $focusBrush.Dispose(); $sfEllipsis.Dispose()

    # Horizontal Divider 2
    $g.DrawLine($divPen, (12.0 * $dpi), (78.0 * $dpi), ($w - 12.0 * $dpi), (78.0 * $dpi))
    $divPen.Dispose()

    # 3. Metrics Grid (4 columns, strictly NO monetary values)
    $colW = ($w - 28.0 * $dpi) / 4.0
    $colY_lbl = 84.0 * $dpi
    $colY_val = 98.0 * $dpi

    # Col 1: 5H QUOTA
    $g.DrawString("5H QUOTA", $fontLabel, $lblBrush, (14.0 * $dpi), $colY_lbl)
    $qText = "--%"
    $qBrushColor = [System.Drawing.Color]::FromArgb(255, 148, 163, 184)
    if ($data -and $null -ne $data.quota5hPercent) {
        $qp = [int]$data.quota5hPercent
        $qText = "${qp}%"
        if ($qp -ge 70) {
            $qBrushColor = [System.Drawing.Color]::FromArgb(255, 52, 211, 153) # Green
        } elseif ($qp -ge 50) {
            $qBrushColor = [System.Drawing.Color]::FromArgb(255, 250, 204, 21) # Yellow
        } elseif ($qp -ge 20) {
            $qBrushColor = [System.Drawing.Color]::FromArgb(255, 251, 146, 60) # Orange
        } else {
            $qBrushColor = [System.Drawing.Color]::FromArgb(255, 239, 68, 68)  # Red
        }
    }
    $qBrush = New-Object System.Drawing.SolidBrush $qBrushColor
    $g.DrawString($qText, $fontVal, $qBrush, (14.0 * $dpi), $colY_val)
    $qBrush.Dispose()

    # Col 2: CACHE HIT
    $x2 = (14.0 * $dpi) + $colW
    $g.DrawString("CACHE HIT", $fontLabel, $lblBrush, $x2, $colY_lbl)
    $hitText = "--%"
    if ($data -and $null -ne $data.cacheHitRate) {
        $hitRate = [double]$data.cacheHitRate
        $hitText = "{0:0.#}%" -f ($hitRate * 100.0)
    }
    $valBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 226, 232, 240))
    $g.DrawString($hitText, $fontVal, $valBrush, $x2, $colY_val)

    # Col 3: CONTEXT
    $x3 = (14.0 * $dpi) + ($colW * 2.0)
    $g.DrawString("CONTEXT", $fontLabel, $lblBrush, $x3, $colY_lbl)
    $ctxText = "--%"
    if ($data -and $null -ne $data.contextPercent) {
        $ctxVal = [int]$data.contextPercent
        $ctxText = "${ctxVal}%"
    }
    $g.DrawString($ctxText, $fontVal, $valBrush, $x3, $colY_val)

    # Col 4: AGENTS
    $x4 = (14.0 * $dpi) + ($colW * 3.0)
    $g.DrawString("AGENTS", $fontLabel, $lblBrush, $x4, $colY_lbl)
    $agCount = 0
    if ($data) {
        if ($null -ne $data.agentCount) { $agCount = [int]$data.agentCount }
        elseif ($null -ne $data.runningCount) { $agCount = [int]$data.runningCount }
    }
    $agText = if ($agCount -gt 0) { "$agCount Active" } else { "Idle" }
    $agBrushColor = if ($agCount -gt 0) { [System.Drawing.Color]::FromArgb(255, 52, 211, 153) } else { [System.Drawing.Color]::FromArgb(255, 148, 163, 184) }
    $agBrush = New-Object System.Drawing.SolidBrush $agBrushColor
    $g.DrawString($agText, $fontVal, $agBrush, $x4, $colY_val)
    $agBrush.Dispose()

    $valBrush.Dispose()
    $lblBrush.Dispose()
    $fontHeader.Dispose()
    $fontBadge.Dispose()
    $fontLabel.Dispose()
    $fontVal.Dispose()
    $fontFocus.Dispose()

    $flyout.SetBitmap($bmp, 252)
    $g.Dispose()
    $bmp.Dispose()
}

function Position-Flyout() {
    $dpi = Get-CurrentDpiScale $form.Handle
    $script:dpiScale = $dpi
    $fw = [int][math]::Round(284 * $dpi)
    $fh = [int][math]::Round(146 * $dpi)
    $flyout.Size = New-Object System.Drawing.Size($fw, $fh)

    $wa = [System.Windows.Forms.Screen]::FromControl($form).WorkingArea
    # Center horizontally with capsule
    $fx = [int]($form.Left + ($form.Width / 2) - ($fw / 2))
    # Place above capsule if room, else below
    $spaceAbove = $form.Top - $wa.Top
    $fy = if ($spaceAbove -gt ($fh + 12)) {
        $form.Top - $fh - [int][math]::Round(6 * $dpi)
    } else {
        $form.Bottom + [int][math]::Round(6 * $dpi)
    }

    # Clamp inside screen working area
    $fx = [math]::Max($wa.Left + 8, [math]::Min($wa.Right - $fw - 8, $fx))
    $fy = [math]::Max($wa.Top + 8, [math]::Min($wa.Bottom - $fh - 8, $fy))

    $flyout.SetBounds($fx, $fy, $fw, $fh)
}

function Show-Flyout() {
    if (-not $flyout.IsHandleCreated) {
        $flyout.CreateControl()
    }
    Position-Flyout
    Render-Flyout
    $script:flyoutVisible = $true
    [AgPulseWin32]::ShowWindow($flyout.Handle, 4) | Out-Null # SW_SHOWNOACTIVATE
    [AgPulseWin32]::SetWindowPos($flyout.Handle, [IntPtr](-1), 0, 0, 0, 0, 0x0053) | Out-Null # HWND_TOPMOST | SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE | SWP_SHOWWINDOW
}

function Hide-Flyout() {
    if ($script:flyoutVisible) {
        $script:flyoutVisible = $false
        $flyout.Hide()
    }
}

function Toggle-Flyout() {
    if ($script:flyoutVisible) {
        Hide-Flyout
    } else {
        Show-Flyout
    }
}

# Mouse interactions: click to toggle flyout / expand edge tab, drag to move / dock to edge
$script:isMouseDown = $false
$script:hasDragged  = $false
$script:mouseDownPos = New-Object System.Drawing.Point(0, 0)
$script:dragStartForm = New-Object System.Drawing.Point(0, 0)

$form.Add_MouseDown({
    param($s, $e)
    if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
        $script:isMouseDown = $true
        $script:hasDragged = $false
        $script:mouseDownPos = [System.Windows.Forms.Cursor]::Position
        $script:dragStartForm = $form.Location
    } elseif ($e.Button -eq [System.Windows.Forms.MouseButtons]::Right) {
        Hide-Flyout
        $menu.Show([System.Windows.Forms.Cursor]::Position)
    }
})

$form.Add_MouseMove({
    param($s, $e)
    if ($script:isMouseDown) {
        $cur = [System.Windows.Forms.Cursor]::Position
        $dx = [math]::Abs($cur.X - $script:mouseDownPos.X)
        $dy = [math]::Abs($cur.Y - $script:mouseDownPos.Y)
        if ($dx -gt 5 -or $dy -gt 5) {
            $script:hasDragged = $true
            Hide-Flyout
            if ($script:isDocked) {
                # Expand dynamically during dragging
                $script:isDocked = $false
                Update-CapsuleWidth
            }
            $form.Left = $script:dragStartForm.X + ($cur.X - $script:mouseDownPos.X)
            $form.Top  = $script:dragStartForm.Y + ($cur.Y - $script:mouseDownPos.Y)
            Clamp-ToWorkingArea
        }
    } else {
        if ($script:isDocked -or $script:dockEdge -ne "none") {
            $form.Cursor = [System.Windows.Forms.Cursors]::Hand
        } else {
            $form.Cursor = [System.Windows.Forms.Cursors]::SizeAll
        }
    }
})

$form.Add_MouseUp({
    param($s, $e)
    if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
        $script:isMouseDown = $false
        if ($script:hasDragged) {
            $script:hasDragged = $false
            Hide-Flyout
            $wa = [System.Windows.Forms.Screen]::FromControl($form).WorkingArea
            $edgeThreshold = [int][math]::Round(32 * $script:dpiScale)

            $nearRight = ($form.Right -ge ($wa.Right - $edgeThreshold))
            $nearLeft  = ($form.Left -le ($wa.Left + $edgeThreshold))
            $nearTop   = ($form.Top -le ($wa.Top + $edgeThreshold))

            if ($nearRight) {
                $script:dockEdge = "right"
                $script:isDocked = $true
            } elseif ($nearLeft) {
                $script:dockEdge = "left"
                $script:isDocked = $true
            } elseif ($nearTop) {
                $script:dockEdge = "top"
                $script:isDocked = $true
            } else {
                # User dragged capsule out into the screen
                $script:dockEdge = "none"
                $script:isDocked = $false
                $cfg.X = $form.Left
                $cfg.Y = $form.Top
            }
            $cfg.DockEdge = $script:dockEdge
            $cfg.IsDocked = $script:isDocked
            Save-Config
            Update-CapsuleWidth
        } else {
            # Pure click
            if ($script:dockEdge -ne "none" -and $script:isDocked) {
                # Collapsed at edge: clicking expands it!
                $script:isDocked = $false
                $cfg.IsDocked = $false
                Save-Config
                Update-CapsuleWidth
            } else {
                # Expanded / free-floating: single click toggles the mini flyout card!
                Toggle-Flyout
            }
        }
    }
})

# System Tray Icon & Context Menu
$tray = New-Object System.Windows.Forms.NotifyIcon
$tray.Icon = $IconOffline
$tray.Text = "Antigravity Usage"
$tray.Visible = $true

$menu = New-Object System.Windows.Forms.ContextMenuStrip

$miToggle = $menu.Items.Add("Show / Hide Floating Bar")
$miToggle.Add_Click({
    if ($form.Visible) { Hide-Flyout; $form.Hide() } else { $form.Show(); $form.BringToFront() }
})

$miDock = $menu.Items.Add("Dock to Edge / Collapse")
$miDock.Add_Click({
    Hide-Flyout
    $wa = [System.Windows.Forms.Screen]::FromControl($form).WorkingArea
    if ($form.Left -gt ($wa.Left + $wa.Width / 2)) {
        $script:dockEdge = "right"
    } else {
        $script:dockEdge = "left"
    }
    $script:isDocked = $true
    $cfg.DockEdge = $script:dockEdge
    $cfg.IsDocked = $true
    Save-Config
    Update-CapsuleWidth
})

$miTop = New-Object System.Windows.Forms.ToolStripMenuItem("Always on Top")
$miTop.CheckOnClick = $true
$miTop.Checked = $cfg.TopMost
$miTop.Add_Click({
    $form.TopMost = $miTop.Checked
    $cfg.TopMost = $miTop.Checked
    Save-Config
})
$menu.Items.Add($miTop) | Out-Null

$menu.Items.Add("-") | Out-Null

function Exit-FloatingBar() {
    Hide-Flyout
    if ($timer) { $timer.Stop() }
    if ($pulseTimer) { $pulseTimer.Stop() }
    if ($tray) {
        $tray.Visible = $false
        $tray.Dispose()
    }
    if ($script:hasMutex -and $script:singleMutex) {
        try { $script:singleMutex.ReleaseMutex() } catch {}
    }
    if ($script:singleMutex) {
        try { $script:singleMutex.Dispose() } catch {}
    }
    if ($flyout) { $flyout.Close() }
    $form.Close()
}

$miExit = $menu.Items.Add("Exit")
$miExit.Add_Click({ Exit-FloatingBar })

$tray.ContextMenuStrip = $menu
$tray.Add_MouseClick({
    param($s, $e)
    if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
        if ($form.Visible) {
            if ($script:isDocked) {
                # Click tray icon can un-collapse it
                $script:isDocked = $false
                Update-CapsuleWidth
            } else {
                Hide-Flyout
                $form.Hide()
            }
        } else {
            $form.Show()
            $form.BringToFront()
        }
    }
})

# Smooth breathing glow animation while running or action needed
$pulseTimer = New-Object System.Windows.Forms.Timer
$pulseTimer.Interval = 90
$pulseTimer.Add_Tick({
    if (($script:statusState -eq "running" -or $script:statusState -eq "action_needed") -and $form.Visible) {
        $script:pulsePhase += 0.25
        if ($script:pulsePhase -gt 6.283) { $script:pulsePhase -= 6.283 }
        Render-FloatingBar
    }
})
$pulseTimer.Start()

# Live status polling timer (1s)
$script:sidecarMissingCount = 0
$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 1000
$timer.Add_Tick({
    try {
        # Follow Antigravity lifecycle
        $agProcs = Get-Process -Name "Antigravity" -ErrorAction SilentlyContinue
        if (-not $agProcs) {
            Exit-FloatingBar
            return
        }
        if (Test-Path $SidecarFile) {
            try {
                $sc = Get-Content $SidecarFile -Raw -Encoding UTF8 | ConvertFrom-Json
                if ($null -ne $sc.pid -and [int]$sc.pid -gt 0) {
                    $scProc = Get-Process -Id ([int]$sc.pid) -ErrorAction SilentlyContinue
                    if ($scProc) {
                        $script:sidecarMissingCount = 0
                    } else {
                        $script:sidecarMissingCount++
                        if ($script:sidecarMissingCount -ge 6) {
                            Exit-FloatingBar
                            return
                        }
                    }
                }
            } catch {}
        }

        if (-not (Test-Path $StatusFile)) {
            $script:statusState = "offline"
            $script:statusText  = "Waiting..."
            [string[]]$script:statusLines = @("Waiting...")
            $script:accentColor = $ColorOffline
            $tray.Icon = $IconOffline
            $script:latestStatusData = $null
            Update-CapsuleWidth
            if ($script:flyoutVisible) { Render-Flyout }
            return
        }
        $raw = Get-Content $StatusFile -Raw -Encoding UTF8
        $data = $raw | ConvertFrom-Json
        $script:latestStatusData = $data
        $nowMs = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
        $ageMs = $nowMs - [long]$data.updatedAt
        $isOffline = ($data.connection -ne 'live') -or ($ageMs -gt 30000)
        $runningCount = 0
        if ($null -ne $data.runningCount) { $runningCount = [int]$data.runningCount }
        elseif ([bool]$data.running) { $runningCount = 1 }
        $isRunning = (-not $isOffline) -and ($runningCount -gt 0)
        $isActionNeeded = (-not $isOffline) -and ([bool]$data.actionNeeded -or ($null -ne $data.waitingCount -and [int]$data.waitingCount -gt 0) -or ($data.status -eq 'waiting'))

        # 5-hour quota ring color around logo
        $script:quotaRingColor = $null
        $script:quotaWarning   = $false
        if ($null -ne $data.quota5hPercent) {
            $qPct = [double]$data.quota5hPercent
            if ($qPct -lt 20) {
                $script:quotaRingColor = [System.Drawing.Color]::FromArgb(255, 239, 68, 68)   # Red
                $script:quotaWarning = $true
            } elseif ($qPct -lt 50) {
                $script:quotaRingColor = [System.Drawing.Color]::FromArgb(255, 251, 146, 60)  # Orange
                $script:quotaWarning = $true
            } elseif ($qPct -lt 70) {
                $script:quotaRingColor = [System.Drawing.Color]::FromArgb(255, 250, 204, 21)  # Yellow
                $script:quotaWarning = $true
            } else {
                $script:quotaRingColor = [System.Drawing.Color]::FromArgb(255, 52, 211, 153)  # Green
            }
        }

        # Fine-grained phase & tool recognition
        $phase = if ($null -ne $data.phase) { [string]$data.phase } else { "" }
        $tool  = if ($null -ne $data.tool)  { [string]$data.tool }  else { "" }

        if ($isOffline) {
            $script:statusState = "offline"
            $script:accentColor = $ColorOffline
            $tray.Icon = $IconOffline
            $statusLabel = "Offline"
            [string[]]$script:statusLines = @("Offline")
        } elseif ($isActionNeeded) {
            if ($script:statusState -ne "action_needed" -and $script:isDocked -and $script:dockEdge -ne "none") {
                $script:isDocked = $false
                $cfg.IsDocked = $false
                Save-Config
            }
            $script:statusState = "action_needed"
            $script:accentColor = $ColorActionNeeded
            $tray.Icon = $IconActionNeeded
            $statusLabel = "Action Needed"
            if ($isRunning) {
                $elapsedSec = $data.elapsedSeconds
                if ($null -ne $data.runningStartedAt -and [long]$data.runningStartedAt -gt 0) {
                    $elapsedSec = [math]::Max(0, [math]::Floor(($nowMs - [long]$data.runningStartedAt) / 1000.0))
                }
                $el = Format-Elapsed $elapsedSec; if (-not $el) { $el = "0s" }
                [string[]]$script:statusLines = @("Action Needed", "Running $el")
                $statusLabel = "Action Needed (Running $el)"
            } else {
                [string[]]$script:statusLines = @("Action Needed")
                $statusLabel = "Action Needed"
            }
        } elseif ($isRunning) {
            $script:statusState = "running"
            $script:accentColor = $ColorRunning
            $tray.Icon = $IconRunning
            $tasks = @()
            if ($null -ne $data.runningTasks) {
                $tasks = @($data.runningTasks)
            }
            if ($tasks.Count -ge 2) {
                $t1Sec = $tasks[0].elapsedSeconds
                if ($null -ne $tasks[0].startedAt -and [long]$tasks[0].startedAt -gt 0) {
                    $t1Sec = [math]::Max(0, [math]::Floor(($nowMs - [long]$tasks[0].startedAt) / 1000.0))
                }
                $t2Sec = $tasks[1].elapsedSeconds
                if ($null -ne $tasks[1].startedAt -and [long]$tasks[1].startedAt -gt 0) {
                    $t2Sec = [math]::Max(0, [math]::Floor(($nowMs - [long]$tasks[1].startedAt) / 1000.0))
                }
                $el1 = Format-Elapsed $t1Sec; if (-not $el1) { $el1 = "0s" }
                $el2 = Format-Elapsed $t2Sec; if (-not $el2) { $el2 = "0s" }
                $extra = if ($tasks.Count -gt 2) { " (+$($tasks.Count - 2))" } else { "" }
                $script:statusLines = @("Task 1  $el1", "Task 2  $el2$extra")
                $statusLabel = "$($tasks.Count) Running ($el1 / $el2)"
            } else {
                $elapsedSec = $data.elapsedSeconds
                if ($null -ne $data.runningStartedAt -and [long]$data.runningStartedAt -gt 0) {
                    $elapsedSec = [math]::Max(0, [math]::Floor(($nowMs - [long]$data.runningStartedAt) / 1000.0))
                }
                $el = Format-Elapsed $elapsedSec; if (-not $el) { $el = "0s" }

                # Granular phase indication in capsule
                if ($phase -eq "thinking") {
                    $statusLabel = "Thinking $el"
                } elseif ($phase -eq "tool" -and $tool) {
                    $shortTool = if ($tool.Length -gt 14) { $tool.Substring(0, 12) + ".." } else { $tool }
                    $statusLabel = "$shortTool $el"
                } elseif ($phase -eq "waiting") {
                    $statusLabel = "Waiting $el"
                } else {
                    if ($runningCount -gt 1) {
                        $statusLabel = "$runningCount Running $el"
                    } else {
                        $statusLabel = "Running $el"
                    }
                }
                [string[]]$script:statusLines = @($statusLabel)
            }
        } else {
            $script:statusState = "idle"
            $script:accentColor = $ColorIdle
            $tray.Icon = $IconIdle
            $statusLabel = "Free"
            [string[]]$script:statusLines = @("Free")
        }

        $script:statusText = $statusLabel
        Update-CapsuleWidth

        if ($script:flyoutVisible) {
            Render-Flyout
        }

        $tip = "Antigravity: $statusLabel"
        if ($data.project -and $data.project.name) { $tip += " | $($data.project.name)" }
        if ($tip.Length -gt 63) { $tip = $tip.Substring(0, 63) }
        $tray.Text = $tip
    } catch {}
})
$timer.Start()

$form.Add_Shown({
    $form.Visible = $true
    [AgPulseWin32]::ShowWindow($form.Handle, 4) | Out-Null
    [AgPulseWin32]::SetWindowPos($form.Handle, [IntPtr](-1), 0, 0, 0, 0, 0x0043) | Out-Null
    Update-CapsuleWidth
})
$form.Show()
[AgPulseWin32]::ShowWindow($form.Handle, 4) | Out-Null
[AgPulseWin32]::SetWindowPos($form.Handle, [IntPtr](-1), 0, 0, 0, 0, 0x0043) | Out-Null

[System.Windows.Forms.Application]::Run($form)
