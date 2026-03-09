import os
import re

# We will apply this to the 6 HTML files we found
html_files = [
    "index.html",
    "development.html",
    "emulators.html",
    "free-fire-download.html",
    "free-panels.html",
    "projects-csharp-cpp.html"
]

base_dir = r"c:\Users\tigerm\Desktop\project\TGR SITE WEB\page"

# This dictionary holds the string replacements we will do to fix the English spelling/grammar AND apply the data-i18n tags.
# Key is the exact current HTML snippet (or Regex), Value is what we replace it with.
# Some matches might be regex to catch slight spacing differences.

replacements = [
    # General Header / Click Overlay
    (r"Cheaters Gaming & Development Services", r'<span data-i18n="hero_sub">Cheaters Gaming & Development Services</span>'),
    (r"Click anywhere to enter", r'<span data-i18n="click_enter">Click anywhere to enter</span>'),
    (r"Cheaters Gaming Services & Development", r'<span data-i18n="hero_title">Gaming Services & Development</span>'),
    (r"Cheaters Gaming Services", r'<span data-i18n="hero_title">Gaming Services & Development</span>'),

    (r"High-quality gaming services, server panels, emulators, Download Free Fire.\s*Professional development in C#, C\+\+, and modern web technologies.", 
     r'<span data-i18n="hero_desc">High-quality gaming services, server panels, emulators, and Free Fire downloads. Professional development in C#, C++, and modern web technologies.</span>'),

    (r"C# Development", r'<span data-i18n="badge_csharp">C# Development</span>'),
    (r"C\+\+ Programming", r'<span data-i18n="badge_cpp">C++ Programming</span>'),
    (r"Server Panels", r'<span data-i18n="badge_panels">Server Panels</span>'),
    (r"Free Fire", r'<span data-i18n="badge_ff">Free Fire</span>'),
    (r"Gaming Services", r'<span data-i18n="badge_services">Gaming Services</span>'),

    (r"Explore Services", r'<span data-i18n="btn_explore">Explore Services</span>'),
    (r"Get in Touch", r'<span data-i18n="btn_contact">Get in Touch</span>'),

    (r"Lead Developer & Gaming Services Specialist", r'<span data-i18n="profile_bio">Lead Developer & Gaming Specialist</span>'),

    # Services section
    (r">Our Services<", r'><span data-i18n="services_title">Our Services</span><'),
    (r"Cheaters gaming and development services for optimal performance", r'<span data-i18n="services_subtitle">Premium gaming and development services for optimal performance</span>'),
    
    (r">Free Panel<", r'><span data-i18n="service_free_panel">Free Panels</span><'),
    (r"\*AIMBOT AI\* \*ALL ESP\* \*TELEPORTMAP\*\s*Enjoy the free version, No Virus , All Fucntion 100% safe\.", 
     r'<span data-i18n="service_free_panel_desc">*AIMBOT AI* *ALL ESP* *TELEPORTMAP* Enjoy the free version, No Virus, All Functions 100% Safe.</span>'),

    (r">Download Free Fire Official<", r'><span data-i18n="service_ff_title">Download Free Fire Official</span><'),
    (r"free fire PlayStore 32bit & free fire X86 beta", r'<span data-i18n="service_ff_desc">Free Fire PlayStore 32-bit & Free Fire x86 Beta</span>'),

    (r">Development<", r'><span data-i18n="service_dev_title">Development</span><'),
    (r"Professional software development in C#, C\+\+, and modern web technologies\.", r'<span data-i18n="service_dev_desc">Professional software development in C#, C++, and modern web technologies.</span>'),
    
    (r">Emulators<", r'><span data-i18n="service_emu_title">Emulators</span><'),
    (r"Optimized gaming emulators with enhanced performance and customization options\.", r'<span data-i18n="service_emu_desc">Optimized gaming emulators with enhanced performance and customization options.</span>'),

    (r">Projects c#'C\+\+<", r'><span data-i18n="service_proj_title">Projects C# & C++</span><'),
    (r"Internal and external projects in C#, C\+\+, and website development\.", r'<span data-i18n="service_proj_desc">Internal and external projects in C#, C++, and website development.</span>'),

    # About section
    (r">About ISHOW TGR CLUB<", r'><span data-i18n="about_title">About ISHOW TGR CLUB</span><'),
    (r"We are a Cheaters team specializing in gaming services and software development\.\s*With years of experience in the industry, we provide high-quality solutions for gamers\s*and developers worldwide\.", 
     r'<span data-i18n="about_p1">We are a dedicated team specializing in gaming services and software development. With years of experience in the industry, we provide high-quality solutions for gamers and developers worldwide.</span>'),
    (r"Our expertise includes server management, game development, security solutions,\s*and custom software development using modern technologies like C#, C\+\+, and web frameworks\.", 
     r'<span data-i18n="about_p2">Our expertise includes server management, game development, security solutions, and custom software development using modern technologies like C#, C++, and web frameworks.</span>'),

    (r"Clients Served", r'<span data-i18n="stat_clients">Clients Served</span>'),
    (r">Projects<", r'><span data-i18n="stat_projects">Projects</span><'),
    (r">Support<", r'><span data-i18n="stat_support">Support</span><'),

    (r">Fast & Reliable<", r'><span data-i18n="feat_fast">Fast & Reliable</span><'),
    (r"Our services are optimized for speed and reliability, ensuring the best experience\.", r'<span data-i18n="feat_fast_desc">Our services are optimized for speed and reliability, ensuring the best experience.</span>'),
    (r">Secure<", r'><span data-i18n="feat_secure">Secure</span><'),
    (r"Advanced security measures to protect your data and ensure safe operations\.", r'<span data-i18n="feat_secure_desc">Advanced security measures to protect your data and ensure safe operations.</span>'),

    # Footer
    (r"Cheaters gaming and development services\.\s*Contact us for custom solutions and premium support\.", 
     r'<span data-i18n="footer_desc">Premium gaming and development services. Contact us for custom solutions and advanced support.</span>'),
    (r">Contact on WhatsApp<", r'><span data-i18n="btn_whatsapp">Contact on WhatsApp</span><'),
    (r">Contact Us<", r'><span data-i18n="btn_contact_us">Contact Us</span><'),
    (r">Quick Links<", r'><span data-i18n="footer_quick">Quick Links</span><'),
    (r">Home<", r'><span data-i18n="nav_home">Home</span><'),
    (r">Services<", r'><span data-i18n="nav_services">Services</span><'),
    (r">About<", r'><span data-i18n="nav_about">About</span><'),
    (r">Contact<", r'><span data-i18n="nav_contact">Contact</span><'),
    (r">Connect<", r'><span data-i18n="footer_connect">Connect</span><'),
    (r"Professional Gaming Services & Development", r'<span data-i18n="footer_rights">Professional Gaming Services & Development</span>'),
    (r"All rights reserved\.", r'<span data-i18n="all_rights">All rights reserved.</span>'),

    # Header internal pages
    (r">Back to Home<", r'><span data-i18n="btn_back">Back to Home</span><'),
    (r">Virus-free, 100% safe server panels<", r'><span data-i18n="panels_sub">Virus-free, 100% safe server panels</span><'),

    (r">If you want to buy, contact me<", r'><span data-i18n="buy_title">If you want to buy, contact me</span><'),
    (r">Contactez-moi directement sur WhatsApp<", r'><span data-i18n="buy_desc">Contact me directly on WhatsApp</span><'),
    (r">WhatsApp Contact<", r'><span data-i18n="btn_wa_contact">WhatsApp Contact</span><'),

    (r"Download our collection of free server panels, optimized for performance and security\. All files are\s*thoroughly tested and guaranteed virus-free\.", 
     r'<span data-i18n="panels_desc">Download our collection of free server panels, optimized for performance and security. All files are thoroughly tested and guaranteed virus-free.</span>'),

    (r">Available Downloads<", r'><span data-i18n="avail_dl">Available Downloads</span><'),
    (r">FULL SAFE 100%<", r'><span data-i18n="full_safe">FULL SAFE 100%</span><'),
    (r">Download APK<", r'><span data-i18n="btn_dl_apk">Download APK</span><'),
    (r"Updated:", r'<span data-i18n="updated_txt">Updated:</span>'),
    
    (r">Features<", r'><span data-i18n="features_title">Features</span><'),
    (r">Clean panel without viruses 100%<", r'><span data-i18n="feat_clean">100% Clean panels without viruses</span><'),
    (r"All files are scanned and guaranteed safe", r'<span data-i18n="feat_clean_desc">All files are scanned and guaranteed safe</span>'),
    (r">Easy Setup<", r'><span data-i18n="feat_setup">Easy Setup</span><'),
    (r"Simple installation process", r'<span data-i18n="feat_setup_desc">Simple installation process</span>'),
    (r">24/7 Support<", r'><span data-i18n="feat_support">24/7 Support</span><'),
    (r"Get help whenever you need", r'<span data-i18n="feat_support_desc">Get help whenever you need</span>'),
    (r">Regular Updates<", r'><span data-i18n="feat_updates">Regular Updates</span><'),
    (r"Always up-to-date features", r'<span data-i18n="feat_updates_desc">Always up-to-date features</span>'),

    # Free fire download page
    (r">Download Free Fire<", r'><span data-i18n="ff_title">Download Free Fire</span><'),
    (r">Download Free Fire \(32-bit & x86\)<", r'><span data-i18n="ff_sub">Download Free Fire (32-bit & x86)</span><'),
    (r">FREE FIRE OFFICIAL<", r'><span data-i18n="ff_off">FREE FIRE OFFICIAL</span><'),
    (r">Download the official versions of Free Fire\.<br>\s*Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators\.<br>\s*All files are original and untouched\.", 
     r'<span data-i18n="ff_desc">Download the official versions of Free Fire.<br>Choose between the standard PlayStore 32-bit version or the optimized x86 beta for emulators.<br>All files are original and untouched.</span>'),
    
    (r">FREE FIRE 32BIT<", r'><span data-i18n="ff_32">FREE FIRE 32BIT</span><'),
    (r">Official PlayStore Version<", r'><span data-i18n="ff_playstore">Official PlayStore Version</span><'),
    (r">FREE FIRE X86<", r'><span data-i18n="ff_x86">FREE FIRE X86</span><'),
    (r">Optimized Beta Version<", r'><span data-i18n="ff_beta">Optimized Beta Version</span><'),

    (r">Safe & Original<", r'><span data-i18n="feat_safe">Safe & Original</span><'),
    (r"Untouched APK files directly from official sources", r'<span data-i18n="feat_safe_desc">Untouched APK files directly from official sources</span>'),
    (r">High Performance<", r'><span data-i18n="feat_perf">High Performance</span><'),
    (r"x86 version optimized for emulator performance", r'<span data-i18n="feat_perf_desc">x86 version optimized for emulator performance</span>'),
    (r">Direct Download<", r'><span data-i18n="feat_direct">Direct Download</span><'),
    (r"Fast and secure download links", r'<span data-i18n="feat_direct_desc">Fast and secure download links</span>'),

    # Development page
    (r">Custom software solutions and development services<", r'><span data-i18n="dev_sub">Custom software solutions and development services</span><'),
    (r">C# & C\+\+ Development<", r'><span data-i18n="dev_c">C# & C++ Development</span><'),
    (r">We offer professional software development services specializing in C# and C\+\+\.<br>\s*From custom tools to complete applications, we deliver high-quality, optimized code\.<br>\s*Contact us for your custom project requirements\.", 
     r'<span data-i18n="dev_desc">We offer professional software development services specializing in C# and C++.<br>From custom tools to complete applications, we deliver high-quality, optimized code.<br>Contact us for your custom project requirements.</span>'),
    
    (r">Coming Soon<", r'><span data-i18n="dev_soon">Coming Soon</span><'),
    (r">Portfolio and service details are currently under development\.<br>\s*Please contact us directly for development inquiries\.", 
     r'<span data-i18n="dev_soon_desc">Portfolio and service details are currently under development.<br>Please contact us directly for development inquiries.</span>'),

    (r">Custom Tools<", r'><span data-i18n="feat_tools">Custom Tools</span><'),
    (r"Tailored software solutions for your specific needs", r'<span data-i18n="feat_tools_desc">Tailored software solutions for your specific needs</span>'),
    (r">Optimized Code<", r'><span data-i18n="feat_code">Optimized Code</span><'),
    (r"High-performance C\+\+ and C# development", r'<span data-i18n="feat_code_desc">High-performance C++ and C# development</span>'),
    (r">Web Integration<", r'><span data-i18n="feat_web">Web Integration</span><'),
    (r"Seamless connection between desktop and web services", r'<span data-i18n="feat_web_desc">Seamless connection between desktop and web services</span>'),

    # Emulators
    (r">Optimized emulators for the best gaming experience<", r'><span data-i18n="emu_sub">Optimized emulators for the best gaming experience</span><'),
    (r">PREMIUM EMULATORS<", r'><span data-i18n="emu_prem">PREMIUM EMULATORS</span><'),
    (r">Discover our customized and highly optimized Android emulators\.<br>\s*Designed for peak performance, low latency, and maximum compatibility with modern games\.<br>\s*Experience gaming without limits\.", 
     r'<span data-i18n="emu_desc">Discover our customized and highly optimized Android emulators.<br>Designed for peak performance, low latency, and maximum compatibility with modern games.<br>Experience gaming without limits.</span>'),

    (r">Custom MSI App Player<", r'><span data-i18n="emu_msi">Custom MSI App Player</span><'),
    (r">Optimized for Free Fire<", r'><span data-i18n="emu_msi_desc">Optimized for Free Fire</span><'),
    (r">Download Emulator<", r'><span data-i18n="btn_dl_emu">Download Emulator</span><'),
    (r">Custom BlueStacks 5<", r'><span data-i18n="emu_bs5">Custom BlueStacks 5</span><'),
    (r">Ultra Low Latency<", r'><span data-i18n="emu_bs5_desc">Ultra Low Latency</span><'),
    (r">Custom BlueStacks 4<", r'><span data-i18n="emu_bs4">Custom BlueStacks 4</span><'),
    (r">Best for Low End PC<", r'><span data-i18n="emu_bs4_desc">Best for Low End PC</span><'),

    (r">FPS Boost<", r'><span data-i18n="feat_fps">FPS Boost</span><'),
    (r"Tweaked settings for maximum frame rates", r'<span data-i18n="feat_fps_desc">Tweaked settings for maximum frame rates</span>'),
    (r">No Lag<", r'><span data-i18n="feat_lag">No Lag</span><'),
    (r"Optimized engine to prevent stuttering", r'<span data-i18n="feat_lag_desc">Optimized engine to prevent stuttering</span>'),
    (r">Pre-Rooted<", r'><span data-i18n="feat_root">Pre-Rooted</span><'),
    (r"Full access for advanced customization", r'<span data-i18n="feat_root_desc">Full access for advanced customization</span>'),

    # Projects
    (r">c#'C\+\+<", r'><span data-i18n="proj_c">C# & C++</span><'),
    (r">C# & C\+\+ & PY<", r'><span data-i18n="proj_cpp">C# & C++ & PY</span><'),
    (r">Methods Section<", r'><span data-i18n="proj_methods">Methods Section</span><'),
    (r">Under Development<", r'><span data-i18n="proj_under">Under Development</span><'),
    (r"We're crafting something extraordinary! Our premium methods are in development\.\s*Each tool is being carefully tested for maximum performance and safety\.", 
     r'<span data-i18n="proj_desc">We\'re crafting something extraordinary! Our premium methods are in development. Each tool is being carefully tested for maximum performance and safety.</span>')
]

# The Language Switcher HTML to inject into the Navbar
lang_switcher_html = """
                <div class="lang-switcher">
                    <select id="langSelect" onchange="changeLanguage(this.value)">
                        <option value="en">English</option>
                        <option value="fr">Français</option>
                        <option value="es">Español</option>
                        <option value="ar">العربية</option>
                    </select>
                </div>
"""

# Script tags to add before </body>
scripts_html = """
    <script src="translations.js"></script>
    <script src="lang.js"></script>
"""

# Additional CSS to inject before </head>
css_html = """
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
"""

import codecs

for filename in html_files:
    filepath = os.path.join(base_dir, filename)
    if not os.path.exists(filepath):
        continue
        
    with codecs.open(filepath, 'r', 'utf-8') as f:
        content = f.read()

    # Apply text replacements
    for pattern, replacement in replacements:
        content = re.sub(pattern, replacement, content)
        
    # Inject CSS
    if "</head>" in content and ".lang-switcher" not in content:
        content = content.replace("</head>", css_html + "\n</head>")
        
    # Inject Language Switcher
    if '<nav class="main-nav" id="mainNav">' in content and 'class="lang-switcher"' not in content:
        content = content.replace('<nav class="main-nav" id="mainNav">', '<nav class="main-nav" id="mainNav">' + lang_switcher_html)
        
    # Inject Scripts
    if "</body>" in content and "lang.js" not in content:
        content = content.replace("</body>", scripts_html + "\n</body>")
        
    with codecs.open(filepath, 'w', 'utf-8') as f:
        f.write(content)

print("Done updating HTML files.")
