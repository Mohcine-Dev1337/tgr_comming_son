$baseDir = "c:\Users\tigerm\Desktop\project\TGR SITE WEB\page"
$htmlFiles = @(
    "index.html",
    "development.html",
    "emulators.html",
    "free-fire-download.html",
    "free-panels.html",
    "projects-csharp-cpp.html"
)

$langSwitcherHtml = @"
                <div class="lang-switcher">
                    <select id="langSelect" onchange="changeLanguage(this.value)">
                        <option value="en">English</option>
                        <option value="fr">Français</option>
                        <option value="es">Español</option>
                        <option value="ar">العربية</option>
                    </select>
                </div>
"@

$scriptsHtml = @"
    <script src="translations.js"></script>
    <script src="lang.js"></script>
"@

$cssHtml = @"
    <style>
        .lang-switcher {
            margin-left: 15px;
            display: inline-block;
        }
        .lang-switcher select {
            background: var(--glass);
            color: white;
            border: 1px solid rgba(255,255,255,0.2);
            padding: 5px 10px;
            border-radius: 8px;
            font-family: 'Inter', sans-serif;
            outline: none;
            cursor: pointer;
        }
        .lang-switcher select option {
            background: var(--dark);
            color: white;
        }
        
        /* RTL support for Arabic */
        html[dir="rtl"] body {
            text-align: right;
        }
        html[dir="rtl"] .hero-title, html[dir="rtl"] .section-title, html[dir="rtl"] .page-title, html[dir="rtl"] .click-content h1 {
            text-align: center;
        }
        html[dir="rtl"] .back-btn {
            left: auto;
            right: 2rem;
            flex-direction: row-reverse;
        }
        html[dir="rtl"] .mute-btn {
            right: auto;
            left: 2rem;
        }
    </style>
"@

# Array of hash tables for replacements
$replacements = @(
    @{Pattern = 'Cheaters Gaming & Development Services'; Replacement = '<span data-i18n="hero_sub">Cheaters Gaming & Development Services</span>'},
    @{Pattern = 'Click anywhere to enter'; Replacement = '<span data-i18n="click_enter">Click anywhere to enter</span>'},
    @{Pattern = 'Cheaters Gaming Services & Development'; Replacement = '<span data-i18n="hero_title">Gaming Services & Development</span>'},
    @{Pattern = 'Cheaters Gaming Services(?!\s+&)'; Replacement = '<span data-i18n="hero_title">Gaming Services & Development</span>'},

    @{Pattern = 'High-quality gaming services, server panels, emulators, Download Free Fire\.\s*Professional development in C#, C\+\+, and modern web technologies\.'; Replacement = '<span data-i18n="hero_desc">High-quality gaming services, server panels, emulators, and Free Fire downloads. Professional development in C#, C++, and modern web technologies.</span>'},

    @{Pattern = 'C# Development'; Replacement = '<span data-i18n="badge_csharp">C# Development</span>'},
    @{Pattern = 'C\+\+ Programming'; Replacement = '<span data-i18n="badge_cpp">C++ Programming</span>'},
    @{Pattern = 'Server Panels'; Replacement = '<span data-i18n="badge_panels">Server Panels</span>'},
    @{Pattern = '>Free Fire<'; Replacement = '><span data-i18n="badge_ff">Free Fire</span><'},
    @{Pattern = '>Gaming Services<'; Replacement = '><span data-i18n="badge_services">Gaming Services</span><'},

    @{Pattern = 'Explore Services'; Replacement = '<span data-i18n="btn_explore">Explore Services</span>'},
    @{Pattern = 'Get in Touch'; Replacement = '<span data-i18n="btn_contact">Get in Touch</span>'},

    @{Pattern = 'Lead Developer & Gaming Services Specialist'; Replacement = '<span data-i18n="profile_bio">Lead Developer & Gaming Specialist</span>'},

    @{Pattern = '>Our Services<'; Replacement = '><span data-i18n="services_title">Our Services</span><'},
    @{Pattern = 'Cheaters gaming and development services for optimal performance'; Replacement = '<span data-i18n="services_subtitle">Premium gaming and development services for optimal performance</span>'},
    
    @{Pattern = '>Free Panel<'; Replacement = '><span data-i18n="service_free_panel">Free Panels</span><'},
    @{Pattern = '\*AIMBOT AI\* \*ALL ESP\* \*TELEPORTMAP\*\s*Enjoy the free version, No Virus , All Fucntion 100% safe\.'; Replacement = '<span data-i18n="service_free_panel_desc">*AIMBOT AI* *ALL ESP* *TELEPORTMAP* Enjoy the free version, No Virus, All Functions 100% Safe.</span>'},

    @{Pattern = '>Download Free Fire Official<'; Replacement = '><span data-i18n="service_ff_title">Download Free Fire Official</span><'},
    @{Pattern = 'free fire PlayStore 32bit & free fire X86 beta'; Replacement = '<span data-i18n="service_ff_desc">Free Fire PlayStore 32-bit & Free Fire x86 Beta</span>'},

    @{Pattern = '>Development<'; Replacement = '><span data-i18n="service_dev_title">Development</span><'},
    @{Pattern = 'Professional software development in C#, C\+\+, and modern web technologies\.'; Replacement = '<span data-i18n="service_dev_desc">Professional software development in C#, C++, and modern web technologies.</span>'},
    
    @{Pattern = '>Emulators<'; Replacement = '><span data-i18n="service_emu_title">Emulators</span><'},
    @{Pattern = 'Optimized gaming emulators with enhanced performance and customization options\.'; Replacement = '<span data-i18n="service_emu_desc">Optimized gaming emulators with enhanced performance and customization options.</span>'},

    @{Pattern = '>Projects c#''C\+\+<'; Replacement = '><span data-i18n="service_proj_title">Projects C# & C++</span><'},
    @{Pattern = 'Internal and external projects in C#, C\+\+, and website development\.'; Replacement = '<span data-i18n="service_proj_desc">Internal and external projects in C#, C++, and website development.</span>'},

    @{Pattern = '>About ISHOW TGR CLUB<'; Replacement = '><span data-i18n="about_title">About ISHOW TGR CLUB</span><'},
    @{Pattern = 'We are a Cheaters team specializing in gaming services and software development\.\s*With years of experience in the industry, we provide high-quality solutions for gamers\s*and developers worldwide\.'; Replacement = '<span data-i18n="about_p1">We are a dedicated team specializing in gaming services and software development. With years of experience in the industry, we provide high-quality solutions for gamers and developers worldwide.</span>'},
    @{Pattern = 'Our expertise includes server management, game development, security solutions,\s*and custom software development using modern technologies like C#, C\+\+, and web frameworks\.'; Replacement = '<span data-i18n="about_p2">Our expertise includes server management, game development, security solutions, and custom software development using modern technologies like C#, C++, and web frameworks.</span>'},

    @{Pattern = 'Clients Served'; Replacement = '<span data-i18n="stat_clients">Clients Served</span>'},
    @{Pattern = '>Projects<'; Replacement = '><span data-i18n="stat_projects">Projects</span><'},
    @{Pattern = '>Support<'; Replacement = '><span data-i18n="stat_support">Support</span><'},

    @{Pattern = '>Fast & Reliable<'; Replacement = '><span data-i18n="feat_fast">Fast & Reliable</span><'},
    @{Pattern = 'Our services are optimized for speed and reliability, ensuring the best experience\.'; Replacement = '<span data-i18n="feat_fast_desc">Our services are optimized for speed and reliability, ensuring the best experience.</span>'},
    @{Pattern = '>Secure<'; Replacement = '><span data-i18n="feat_secure">Secure</span><'},
    @{Pattern = 'Advanced security measures to protect your data and ensure safe operations\.'; Replacement = '<span data-i18n="feat_secure_desc">Advanced security measures to protect your data and ensure safe operations.</span>'},

    @{Pattern = 'Cheaters gaming and development services\.\s*Contact us for custom solutions and premium support\.'; Replacement = '<span data-i18n="footer_desc">Premium gaming and development services. Contact us for custom solutions and advanced support.</span>'},
    @{Pattern = '>Contact on WhatsApp<'; Replacement = '><span data-i18n="btn_whatsapp">Contact on WhatsApp</span><'},
    @{Pattern = '>Contact Us<'; Replacement = '><span data-i18n="btn_contact_us">Contact Us</span><'},
    @{Pattern = '>Quick Links<'; Replacement = '><span data-i18n="footer_quick">Quick Links</span><'},
    @{Pattern = '>Home<'; Replacement = '><span data-i18n="nav_home">Home</span><'},
    @{Pattern = '>Services<'; Replacement = '><span data-i18n="nav_services">Services</span><'},
    @{Pattern = '>About<'; Replacement = '><span data-i18n="nav_about">About</span><'},
    @{Pattern = '>Contact<'; Replacement = '><span data-i18n="nav_contact">Contact</span><'},
    @{Pattern = '>Connect<'; Replacement = '><span data-i18n="footer_connect">Connect</span><'},
    @{Pattern = 'Professional Gaming Services & Development'; Replacement = '<span data-i18n="footer_rights">Professional Gaming Services & Development</span>'},
    @{Pattern = 'All rights reserved\.'; Replacement = '<span data-i18n="all_rights">All rights reserved.</span>'},

    @{Pattern = '>Back to Home<'; Replacement = '><span data-i18n="btn_back">Back to Home</span><'},
    @{Pattern = '>Virus-free, 100% safe server panels<'; Replacement = '><span data-i18n="panels_sub">Virus-free, 100% safe server panels</span><'},

    @{Pattern = '>If you want to buy, contact me<'; Replacement = '><span data-i18n="buy_title">If you want to buy, contact me</span><'},
    @{Pattern = '>Contactez-moi directement sur WhatsApp<'; Replacement = '><span data-i18n="buy_desc">Contact me directly on WhatsApp</span><'},
    @{Pattern = '>WhatsApp Contact<'; Replacement = '><span data-i18n="btn_wa_contact">WhatsApp Contact</span><'},

    @{Pattern = 'Download our collection of free server panels, optimized for performance and security\. All files are\s*thoroughly tested and guaranteed virus-free\.'; Replacement = '<span data-i18n="panels_desc">Download our collection of free server panels, optimized for performance and security. All files are thoroughly tested and guaranteed virus-free.</span>'},

    @{Pattern = '>Available Downloads<'; Replacement = '><span data-i18n="avail_dl">Available Downloads</span><'},
    @{Pattern = '>FULL SAFE 100%<'; Replacement = '><span data-i18n="full_safe">FULL SAFE 100%</span><'},
    @{Pattern = '>Download APK<'; Replacement = '><span data-i18n="btn_dl_apk">Download APK</span><'},
    @{Pattern = 'Updated:'; Replacement = '<span data-i18n="updated_txt">Updated:</span>'},
    
    @{Pattern = '>Features<'; Replacement = '><span data-i18n="features_title">Features</span><'},
    @{Pattern = '>Clean panel without viruses 100%<'; Replacement = '><span data-i18n="feat_clean">100% Clean panels without viruses</span><'},
    @{Pattern = 'All files are scanned and guaranteed safe'; Replacement = '<span data-i18n="feat_clean_desc">All files are scanned and guaranteed safe</span>'},
    @{Pattern = '>Easy Setup<'; Replacement = '><span data-i18n="feat_setup">Easy Setup</span><'},
    @{Pattern = 'Simple installation process'; Replacement = '<span data-i18n="feat_setup_desc">Simple installation process</span>'},
    @{Pattern = '>24/7 Support<'; Replacement = '><span data-i18n="feat_support">24/7 Support</span><'},
    @{Pattern = 'Get help whenever you need'; Replacement = '<span data-i18n="feat_support_desc">Get help whenever you need</span>'},
    @{Pattern = '>Regular Updates<'; Replacement = '><span data-i18n="feat_updates">Regular Updates</span><'},
    @{Pattern = 'Always up-to-date features'; Replacement = '<span data-i18n="feat_updates_desc">Always up-to-date features</span>'},

    @{Pattern = '>Download Free Fire<'; Replacement = '><span data-i18n="ff_title">Download Free Fire</span><'},
    @{Pattern = '>Download Free Fire \(32-bit &amp; x86\)<'; Replacement = '><span data-i18n="ff_sub">Download Free Fire (32-bit & x86)</span><'},
    @{Pattern = '>FREE FIRE OFFICIAL<'; Replacement = '><span data-i18n="ff_off">FREE FIRE OFFICIAL</span><'},
    @{Pattern = '>Download the official versions of Free Fire\.<br>\s*Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators\.<br>\s*All files are original and untouched\.'; Replacement = '><span data-i18n="ff_desc">Download the official versions of Free Fire.<br>Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators.<br>All files are original and untouched.</span>'},
    
    @{Pattern = '>FREE FIRE 32BIT<'; Replacement = '><span data-i18n="ff_32">FREE FIRE 32BIT</span><'},
    @{Pattern = '>Official PlayStore Version<'; Replacement = '><span data-i18n="ff_playstore">Official PlayStore Version</span><'},
    @{Pattern = '>FREE FIRE X86<'; Replacement = '><span data-i18n="ff_x86">FREE FIRE X86</span><'},
    @{Pattern = '>Optimized Beta Version<'; Replacement = '><span data-i18n="ff_beta">Optimized Beta Version</span><'},

    @{Pattern = '>Safe &amp; Original<'; Replacement = '><span data-i18n="feat_safe">Safe & Original</span><'},
    @{Pattern = 'Untouched APK files directly from official sources'; Replacement = '<span data-i18n="feat_safe_desc">Untouched APK files directly from official sources</span>'},
    @{Pattern = '>High Performance<'; Replacement = '><span data-i18n="feat_perf">High Performance</span><'},
    @{Pattern = 'x86 version optimized for emulator performance'; Replacement = '<span data-i18n="feat_perf_desc">x86 version optimized for emulator performance</span>'},
    @{Pattern = '>Direct Download<'; Replacement = '><span data-i18n="feat_direct">Direct Download</span><'},
    @{Pattern = 'Fast and secure download links'; Replacement = '<span data-i18n="feat_direct_desc">Fast and secure download links</span>'},

    @{Pattern = '>Custom software solutions and development services<'; Replacement = '><span data-i18n="dev_sub">Custom software solutions and development services</span><'},
    @{Pattern = '>C# &amp; C\+\+ Development<'; Replacement = '><span data-i18n="dev_c">C# & C++ Development</span><'},
    @{Pattern = '>We offer professional software development services specializing in C# and C\+\+\.<br>\s*From custom tools to complete applications, we deliver high-quality, optimized code\.<br>\s*Contact us for your custom project requirements\.'; Replacement = '><span data-i18n="dev_desc">We offer professional software development services specializing in C# and C++.<br>From custom tools to complete applications, we deliver high-quality, optimized code.<br>Contact us for your custom project requirements.</span>'},
    
    @{Pattern = '>Coming Soon<'; Replacement = '><span data-i18n="dev_soon">Coming Soon</span><'},
    @{Pattern = '>Portfolio and service details are currently under development\.<br>\s*Please contact us directly for development inquiries\.'; Replacement = '><span data-i18n="dev_soon_desc">Portfolio and service details are currently under development.<br>Please contact us directly for development inquiries.</span>'},

    @{Pattern = '>Custom Tools<'; Replacement = '><span data-i18n="feat_tools">Custom Tools</span><'},
    @{Pattern = 'Tailored software solutions for your specific needs'; Replacement = '<span data-i18n="feat_tools_desc">Tailored software solutions for your specific needs</span>'},
    @{Pattern = '>Optimized Code<'; Replacement = '><span data-i18n="feat_code">Optimized Code</span><'},
    @{Pattern = 'High-performance C\+\+ and C# development'; Replacement = '<span data-i18n="feat_code_desc">High-performance C++ and C# development</span>'},
    @{Pattern = '>Web Integration<'; Replacement = '><span data-i18n="feat_web">Web Integration</span><'},
    @{Pattern = 'Seamless connection between desktop and web services'; Replacement = '<span data-i18n="feat_web_desc">Seamless connection between desktop and web services</span>'},

    @{Pattern = '>Optimized emulators for the best gaming experience<'; Replacement = '><span data-i18n="emu_sub">Optimized emulators for the best gaming experience</span><'},
    @{Pattern = '>PREMIUM EMULATORS<'; Replacement = '><span data-i18n="emu_prem">PREMIUM EMULATORS</span><'},
    @{Pattern = '>Discover our customized and highly optimized Android emulators\.<br>\s*Designed for peak performance, low latency, and maximum compatibility with modern games\.<br>\s*Experience gaming without limits\.'; Replacement = '><span data-i18n="emu_desc">Discover our customized and highly optimized Android emulators.<br>Designed for peak performance, low latency, and maximum compatibility with modern games.<br>Experience gaming without limits.</span>'},

    @{Pattern = '>Custom MSI App Player<'; Replacement = '><span data-i18n="emu_msi">Custom MSI App Player</span><'},
    @{Pattern = '>Optimized for Free Fire<'; Replacement = '><span data-i18n="emu_msi_desc">Optimized for Free Fire</span><'},
    @{Pattern = '>Download Emulator<'; Replacement = '><span data-i18n="btn_dl_emu">Download Emulator</span><'},
    @{Pattern = '>Custom BlueStacks 5<'; Replacement = '><span data-i18n="emu_bs5">Custom BlueStacks 5</span><'},
    @{Pattern = '>Ultra Low Latency<'; Replacement = '><span data-i18n="emu_bs5_desc">Ultra Low Latency</span><'},
    @{Pattern = '>Custom BlueStacks 4<'; Replacement = '><span data-i18n="emu_bs4">Custom BlueStacks 4</span><'},
    @{Pattern = '>Best for Low End PC<'; Replacement = '><span data-i18n="emu_bs4_desc">Best for Low End PC</span><'},

    @{Pattern = '>FPS Boost<'; Replacement = '><span data-i18n="feat_fps">FPS Boost</span><'},
    @{Pattern = 'Tweaked settings for maximum frame rates'; Replacement = '<span data-i18n="feat_fps_desc">Tweaked settings for maximum frame rates</span>'},
    @{Pattern = '>No Lag<'; Replacement = '><span data-i18n="feat_lag">No Lag</span><'},
    @{Pattern = 'Optimized engine to prevent stuttering'; Replacement = '<span data-i18n="feat_lag_desc">Optimized engine to prevent stuttering</span>'},
    @{Pattern = '>Pre-Rooted<'; Replacement = '><span data-i18n="feat_root">Pre-Rooted</span><'},
    @{Pattern = 'Full access for advanced customization'; Replacement = '<span data-i18n="feat_root_desc">Full access for advanced customization</span>'},

    @{Pattern = '>c#''C\+\+<'; Replacement = '><span data-i18n="proj_c">C# & C++</span><'},
    @{Pattern = '>C# &amp; C\+\+ &amp; PY<'; Replacement = '><span data-i18n="proj_cpp">C# & C++ & PY</span><'},
    @{Pattern = '>Methods Section<'; Replacement = '><span data-i18n="proj_methods">Methods Section</span><'},
    @{Pattern = '>Under Development<'; Replacement = '><span data-i18n="proj_under">Under Development</span><'},
    @{Pattern = 'We''re crafting something extraordinary! Our premium methods are in development\.\s*Each tool is being carefully tested for maximum performance and safety\.'; Replacement = '<span data-i18n="proj_desc">We''re crafting something extraordinary! Our premium methods are in development. Each tool is being carefully tested for maximum performance and safety.</span>'}
)


foreach ($filename in $htmlFiles) {
    $filepath = Join-Path -Path $baseDir -ChildPath $filename
    
    if (Test-Path -Path $filepath) {
        # Read content
        $content = Get-Content -Path $filepath -Raw -Encoding UTF8
        
        # Apply replacements
        foreach ($r in $replacements) {
            $content = [regex]::Replace($content, $r.Pattern, $r.Replacement, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        }
        
        # Inject CSS
        if ($content -match "</head>" -and $content -notmatch "\.lang-switcher") {
            $content = $content -replace "</head>", "`n$cssHtml`n</head>"
        }
        
        # Inject Language Switcher
        if ($content -match '<nav class="main-nav" id="mainNav">' -and $content -notmatch 'class="lang-switcher"') {
            $content = $content -replace '<nav class="main-nav" id="mainNav">', ('<nav class="main-nav" id="mainNav">`n' + $langSwitcherHtml)
        }
        
        # Inject Scripts
        if ($content -match "</body>" -and $content -notmatch "lang\.js") {
            $content = $content -replace "</body>", "`n$scriptsHtml`n</body>"
        }
        
        # Save content
        Set-Content -Path $filepath -Value $content -Encoding UTF8
        Write-Host "Updated $($filename)"
    }
}
Write-Host "Done"
