const fs = require('fs');
const path = require('path');

const htmlFiles = [
    "index.html",
    "development.html",
    "emulators.html",
    "free-fire-download.html",
    "free-panels.html",
    "projects-csharp-cpp.html"
];

const baseDir = __dirname;

const replacements = [
    // General Header / Click Overlay
    [/Cheaters Gaming & Development Services/g, '<span data-i18n="hero_sub">Cheaters Gaming & Development Services</span>'],
    [/Click anywhere to enter/g, '<span data-i18n="click_enter">Click anywhere to enter</span>'],
    [/Cheaters Gaming Services & Development/g, '<span data-i18n="hero_title">Gaming Services & Development</span>'],
    [/Cheaters Gaming Services/g, '<span data-i18n="hero_title">Gaming Services & Development</span>'],

    [/High-quality gaming services, server panels, emulators, Download Free Fire\.\s*Professional development in C#, C\+\+, and modern web technologies\./g, 
     '<span data-i18n="hero_desc">High-quality gaming services, server panels, emulators, and Free Fire downloads. Professional development in C#, C++, and modern web technologies.</span>'],

    [/C# Development/g, '<span data-i18n="badge_csharp">C# Development</span>'],
    [/C\+\+ Programming/g, '<span data-i18n="badge_cpp">C++ Programming</span>'],
    [/Server Panels/g, '<span data-i18n="badge_panels">Server Panels</span>'],
    [/>Free Fire</g, '><span data-i18n="badge_ff">Free Fire</span><'],
    [/>Gaming Services</g, '><span data-i18n="badge_services">Gaming Services</span><'],

    [/Explore Services/g, '<span data-i18n="btn_explore">Explore Services</span>'],
    [/Get in Touch/g, '<span data-i18n="btn_contact">Get in Touch</span>'],

    [/Lead Developer & Gaming Services Specialist/g, '<span data-i18n="profile_bio">Lead Developer & Gaming Specialist</span>'],

    // Services section
    [/>Our Services</g, '><span data-i18n="services_title">Our Services</span><'],
    [/Cheaters gaming and development services for optimal performance/g, '<span data-i18n="services_subtitle">Premium gaming and development services for optimal performance</span>'],
    
    [/>Free Panel</g, '><span data-i18n="service_free_panel">Free Panels</span><'],
    [/\*AIMBOT AI\* \*ALL ESP\* \*TELEPORTMAP\*\s*Enjoy the free version, No Virus , All Fucntion 100% safe\./g, 
     '<span data-i18n="service_free_panel_desc">*AIMBOT AI* *ALL ESP* *TELEPORTMAP* Enjoy the free version, No Virus, All Functions 100% Safe.</span>'],

    [/>Download Free Fire Official</g, '><span data-i18n="service_ff_title">Download Free Fire Official</span><'],
    [/free fire PlayStore 32bit & free fire X86 beta/g, '<span data-i18n="service_ff_desc">Free Fire PlayStore 32-bit & Free Fire x86 Beta</span>'],

    [/>Development</g, '><span data-i18n="service_dev_title">Development</span><'],
    [/Professional software development in C#, C\+\+, and modern web technologies\./g, '<span data-i18n="service_dev_desc">Professional software development in C#, C++, and modern web technologies.</span>'],
    
    [/>Emulators</g, '><span data-i18n="service_emu_title">Emulators</span><'],
    [/Optimized gaming emulators with enhanced performance and customization options\./g, '<span data-i18n="service_emu_desc">Optimized gaming emulators with enhanced performance and customization options.</span>'],

    [/>Projects c#'C\+\+</g, '><span data-i18n="service_proj_title">Projects C# & C++</span><'],
    [/Internal and external projects in C#, C\+\+, and website development\./g, '<span data-i18n="service_proj_desc">Internal and external projects in C#, C++, and website development.</span>'],

    // About section
    [/>About ISHOW TGR CLUB</g, '><span data-i18n="about_title">About ISHOW TGR CLUB</span><'],
    [/We are a Cheaters team specializing in gaming services and software development\.\s*With years of experience in the industry, we provide high-quality solutions for gamers\s*and developers worldwide\./g, 
     '<span data-i18n="about_p1">We are a dedicated team specializing in gaming services and software development. With years of experience in the industry, we provide high-quality solutions for gamers and developers worldwide.</span>'],
    [/Our expertise includes server management, game development, security solutions,\s*and custom software development using modern technologies like C#, C\+\+, and web frameworks\./g, 
     '<span data-i18n="about_p2">Our expertise includes server management, game development, security solutions, and custom software development using modern technologies like C#, C++, and web frameworks.</span>'],

    [/Clients Served/g, '<span data-i18n="stat_clients">Clients Served</span>'],
    [/>Projects</g, '><span data-i18n="stat_projects">Projects</span><'],
    [/>Support</g, '><span data-i18n="stat_support">Support</span><'],

    [/>Fast & Reliable</g, '><span data-i18n="feat_fast">Fast & Reliable</span><'],
    [/Our services are optimized for speed and reliability, ensuring the best experience\./g, '<span data-i18n="feat_fast_desc">Our services are optimized for speed and reliability, ensuring the best experience.</span>'],
    [/>Secure</g, '><span data-i18n="feat_secure">Secure</span><'],
    [/Advanced security measures to protect your data and ensure safe operations\./g, '<span data-i18n="feat_secure_desc">Advanced security measures to protect your data and ensure safe operations.</span>'],

    // Footer
    [/Cheaters gaming and development services\.\s*Contact us for custom solutions and premium support\./g, 
     '<span data-i18n="footer_desc">Premium gaming and development services. Contact us for custom solutions and advanced support.</span>'],
    [/>Contact on WhatsApp</g, '><span data-i18n="btn_whatsapp">Contact on WhatsApp</span><'],
    [/>Contact Us</g, '><span data-i18n="btn_contact_us">Contact Us</span><'],
    [/>Quick Links</g, '><span data-i18n="footer_quick">Quick Links</span><'],
    [/>Home</g, '><span data-i18n="nav_home">Home</span><'],
    [/>Services</g, '><span data-i18n="nav_services">Services</span><'],
    [/>About</g, '><span data-i18n="nav_about">About</span><'],
    [/>Contact</g, '><span data-i18n="nav_contact">Contact</span><'],
    [/>Connect</g, '><span data-i18n="footer_connect">Connect</span><'],
    [/Professional Gaming Services & Development/g, '<span data-i18n="footer_rights">Professional Gaming Services & Development</span>'],
    [/All rights reserved\./g, '<span data-i18n="all_rights">All rights reserved.</span>'],

    // Header internal pages
    [/>Back to Home</g, '><span data-i18n="btn_back">Back to Home</span><'],
    [/>Virus-free, 100% safe server panels</g, '><span data-i18n="panels_sub">Virus-free, 100% safe server panels</span><'],

    [/>If you want to buy, contact me</g, '><span data-i18n="buy_title">If you want to buy, contact me</span><'],
    [/>Contactez-moi directement sur WhatsApp</g, '><span data-i18n="buy_desc">Contact me directly on WhatsApp</span><'],
    [/>WhatsApp Contact</g, '><span data-i18n="btn_wa_contact">WhatsApp Contact</span><'],

    [/Download our collection of free server panels, optimized for performance and security\. All files are\s*thoroughly tested and guaranteed virus-free\./g, 
     '<span data-i18n="panels_desc">Download our collection of free server panels, optimized for performance and security. All files are thoroughly tested and guaranteed virus-free.</span>'],

    [/>Available Downloads</g, '><span data-i18n="avail_dl">Available Downloads</span><'],
    [/>FULL SAFE 100%</g, '><span data-i18n="full_safe">FULL SAFE 100%</span><'],
    [/>Download APK</g, '><span data-i18n="btn_dl_apk">Download APK</span><'],
    [/Updated:/g, '<span data-i18n="updated_txt">Updated:</span>'],
    
    [/>Features</g, '><span data-i18n="features_title">Features</span><'],
    [/>Clean panel without viruses 100%</g, '><span data-i18n="feat_clean">100% Clean panels without viruses</span><'],
    [/All files are scanned and guaranteed safe/g, '<span data-i18n="feat_clean_desc">All files are scanned and guaranteed safe</span>'],
    [/>Easy Setup</g, '><span data-i18n="feat_setup">Easy Setup</span><'],
    [/Simple installation process/g, '<span data-i18n="feat_setup_desc">Simple installation process</span>'],
    [/>24/7 Support</g, '><span data-i18n="feat_support">24/7 Support</span><'],
    [/Get help whenever you need/g, '<span data-i18n="feat_support_desc">Get help whenever you need</span>'],
    [/>Regular Updates</g, '><span data-i18n="feat_updates">Regular Updates</span><'],
    [/Always up-to-date features/g, '<span data-i18n="feat_updates_desc">Always up-to-date features</span>'],

    // Free fire download page
    [/>Download Free Fire</g, '><span data-i18n="ff_title">Download Free Fire</span><'],
    [/>Download Free Fire \(32-bit &amp; x86\)</g, '><span data-i18n="ff_sub">Download Free Fire (32-bit & x86)</span><'],
    [/>FREE FIRE OFFICIAL</g, '><span data-i18n="ff_off">FREE FIRE OFFICIAL</span><'],
    [/>Download the official versions of Free Fire\.<br>\s*Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators\.<br>\s*All files are original and untouched\./g, 
     '><span data-i18n="ff_desc">Download the official versions of Free Fire.<br>Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators.<br>All files are original and untouched.</span>'],
    
    [/>FREE FIRE 32BIT</g, '><span data-i18n="ff_32">FREE FIRE 32BIT</span><'],
    [/>Official PlayStore Version</g, '><span data-i18n="ff_playstore">Official PlayStore Version</span><'],
    [/>FREE FIRE X86</g, '><span data-i18n="ff_x86">FREE FIRE X86</span><'],
    [/>Optimized Beta Version</g, '><span data-i18n="ff_beta">Optimized Beta Version</span><'],

    [/>Safe &amp; Original</g, '><span data-i18n="feat_safe">Safe & Original</span><'],
    [/Untouched APK files directly from official sources/g, '<span data-i18n="feat_safe_desc">Untouched APK files directly from official sources</span>'],
    [/>High Performance</g, '><span data-i18n="feat_perf">High Performance</span><'],
    [/x86 version optimized for emulator performance/g, '<span data-i18n="feat_perf_desc">x86 version optimized for emulator performance</span>'],
    [/>Direct Download</g, '><span data-i18n="feat_direct">Direct Download</span><'],
    [/Fast and secure download links/g, '<span data-i18n="feat_direct_desc">Fast and secure download links</span>'],

    // Development page
    [/>Custom software solutions and development services</g, '><span data-i18n="dev_sub">Custom software solutions and development services</span><'],
    [/>C# &amp; C\+\+ Development</g, '><span data-i18n="dev_c">C# & C++ Development</span><'],
    [/>We offer professional software development services specializing in C# and C\+\+\.<br>\s*From custom tools to complete applications, we deliver high-quality, optimized code\.<br>\s*Contact us for your custom project requirements\./g, 
     '><span data-i18n="dev_desc">We offer professional software development services specializing in C# and C++.<br>From custom tools to complete applications, we deliver high-quality, optimized code.<br>Contact us for your custom project requirements.</span>'],
    
    [/>Coming Soon</g, '><span data-i18n="dev_soon">Coming Soon</span><'],
    [/>Portfolio and service details are currently under development\.<br>\s*Please contact us directly for development inquiries\./g, 
     '><span data-i18n="dev_soon_desc">Portfolio and service details are currently under development.<br>Please contact us directly for development inquiries.</span>'],

    [/>Custom Tools</g, '><span data-i18n="feat_tools">Custom Tools</span><'],
    [/Tailored software solutions for your specific needs/g, '<span data-i18n="feat_tools_desc">Tailored software solutions for your specific needs</span>'],
    [/>Optimized Code</g, '><span data-i18n="feat_code">Optimized Code</span><'],
    [/High-performance C\+\+ and C# development/g, '<span data-i18n="feat_code_desc">High-performance C++ and C# development</span>'],
    [/>Web Integration</g, '><span data-i18n="feat_web">Web Integration</span><'],
    [/Seamless connection between desktop and web services/g, '<span data-i18n="feat_web_desc">Seamless connection between desktop and web services</span>'],

    // Emulators
    [/>Optimized emulators for the best gaming experience</g, '><span data-i18n="emu_sub">Optimized emulators for the best gaming experience</span><'],
    [/>PREMIUM EMULATORS</g, '><span data-i18n="emu_prem">PREMIUM EMULATORS</span><'],
    [/>Discover our customized and highly optimized Android emulators\.<br>\s*Designed for peak performance, low latency, and maximum compatibility with modern games\.<br>\s*Experience gaming without limits\./g, 
     '><span data-i18n="emu_desc">Discover our customized and highly optimized Android emulators.<br>Designed for peak performance, low latency, and maximum compatibility with modern games.<br>Experience gaming without limits.</span>'],

    [/>Custom MSI App Player</g, '><span data-i18n="emu_msi">Custom MSI App Player</span><'],
    [/>Optimized for Free Fire</g, '><span data-i18n="emu_msi_desc">Optimized for Free Fire</span><'],
    [/>Download Emulator</g, '><span data-i18n="btn_dl_emu">Download Emulator</span><'],
    [/>Custom BlueStacks 5</g, '><span data-i18n="emu_bs5">Custom BlueStacks 5</span><'],
    [/>Ultra Low Latency</g, '><span data-i18n="emu_bs5_desc">Ultra Low Latency</span><'],
    [/>Custom BlueStacks 4</g, '><span data-i18n="emu_bs4">Custom BlueStacks 4</span><'],
    [/>Best for Low End PC</g, '><span data-i18n="emu_bs4_desc">Best for Low End PC</span><'],

    [/>FPS Boost</g, '><span data-i18n="feat_fps">FPS Boost</span><'],
    [/Tweaked settings for maximum frame rates/g, '<span data-i18n="feat_fps_desc">Tweaked settings for maximum frame rates</span>'],
    [/>No Lag</g, '><span data-i18n="feat_lag">No Lag</span><'],
    [/Optimized engine to prevent stuttering/g, '<span data-i18n="feat_lag_desc">Optimized engine to prevent stuttering</span>'],
    [/>Pre-Rooted</g, '><span data-i18n="feat_root">Pre-Rooted</span><'],
    [/Full access for advanced customization/g, '<span data-i18n="feat_root_desc">Full access for advanced customization</span>'],

    // Projects
    [/>c#'C\+\+</g, '><span data-i18n="proj_c">C# & C++</span><'],
    [/>C# &amp; C\+\+ &amp; PY</g, '><span data-i18n="proj_cpp">C# & C++ & PY</span><'],
    [/>Methods Section</g, '><span data-i18n="proj_methods">Methods Section</span><'],
    [/>Under Development</g, '><span data-i18n="proj_under">Under Development</span><'],
    [/We're crafting something extraordinary! Our premium methods are in development\.\s*Each tool is being carefully tested for maximum performance and safety\./g, 
     '<span data-i18n="proj_desc">We\'re crafting something extraordinary! Our premium methods are in development. Each tool is being carefully tested for maximum performance and safety.</span>']
];

const langSwitcherHtml = `
                <div class="lang-switcher">
                    <select id="langSelect" onchange="changeLanguage(this.value)">
                        <option value="en">English</option>
                        <option value="fr">Français</option>
                        <option value="es">Español</option>
                        <option value="ar">العربية</option>
                    </select>
                </div>
`;

const scriptsHtml = `
    <script src="translations.js"></script>
    <script src="lang.js"></script>
`;

const cssHtml = `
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
`;

for (const filename of htmlFiles) {
    const filepath = path.join(baseDir, filename);
    if (!fs.existsSync(filepath)) continue;

    let content = fs.readFileSync(filepath, 'utf8');

    for (const [pattern, replacement] of replacements) {
        content = content.replace(pattern, replacement);
    }

    if (content.includes("</head>") && !content.includes(".lang-switcher {")) {
        content = content.replace("</head>", cssHtml + "\n</head>");
    }

    if (content.includes('<nav class="main-nav" id="mainNav">') && !content.includes('class="lang-switcher"')) {
        content = content.replace('<nav class="main-nav" id="mainNav">', '<nav class="main-nav" id="mainNav">' + langSwitcherHtml);
    }

    if (content.includes("</body>") && !content.includes("lang.js")) {
        content = content.replace("</body>", scriptsHtml + "\n</body>");
    }

    fs.writeFileSync(filepath, content, 'utf8');
}

console.log("Done updating HTML files via nodejs.");
