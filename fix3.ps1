$ErrorActionPreference = "Stop"

$initParticlesScript = @"

    <!-- Particles Generator -->
    <canvas class="particle-canvas" id="particle-canvas"></canvas>

    <!-- Footer -->
"@

$jsParticlesScript = @"
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            initParticles();
        });

        // ===== PARTICLE SYSTEM =====
        function initParticles() {
            const canvas = document.getElementById('particle-canvas');
            const ctx = canvas.getContext('2d');

            let particles = [];
            const particleCount = 100;

            function resizeCanvas() {
                canvas.width = window.innerWidth;
                canvas.height = window.innerHeight;
            }

            function createParticles() {
                particles = [];
                for (let i = 0; i < particleCount; i++) {
                    particles.push({
                        x: Math.random() * canvas.width,
                        y: Math.random() * canvas.height,
                        size: Math.random() * 3 + 1,
                        speedX: Math.random() * 1 - 0.5,
                        speedY: Math.random() * 1 - 0.5,
                        color: `rgba(255, ${Math.floor(Math.random() * 100 + 100)}, ${Math.floor(Math.random() * 50)}, 0.8)`
                    });
                }
            }

            function animateParticles() {
                ctx.clearRect(0, 0, canvas.width, canvas.height);

                for (let i = 0; i < particles.length; i++) {
                    for (let j = i + 1; j < particles.length; j++) {
                        const dx = particles[i].x - particles[j].x;
                        const dy = particles[i].y - particles[j].y;
                        const distance = Math.sqrt(dx * dx + dy * dy);

                        if (distance < 100) {
                            ctx.beginPath();
                            ctx.strokeStyle = `rgba(255, 100, 50, ${0.2 * (1 - distance / 100)})`;
                            ctx.lineWidth = 0.5;
                            ctx.moveTo(particles[i].x, particles[i].y);
                            ctx.lineTo(particles[j].x, particles[j].y);
                            ctx.stroke();
                        }
                    }

                    particles[i].x += particles[i].speedX;
                    particles[i].y += particles[i].speedY;

                    if (particles[i].x < 0 || particles[i].x > canvas.width) particles[i].speedX *= -1;
                    if (particles[i].y < 0 || particles[i].y > canvas.height) particles[i].speedY *= -1;

                    ctx.beginPath();
                    ctx.arc(particles[i].x, particles[i].y, particles[i].size, 0, Math.PI * 2);
                    ctx.fillStyle = particles[i].color;
                    ctx.fill();
                }
                requestAnimationFrame(animateParticles);
            }

            window.addEventListener('resize', resizeCanvas);
            resizeCanvas();
            createParticles();
            animateParticles();
        }
    </script>
"@

$cssParticles = @"

        /* ===== BACKGROUND & PARTICLES ===== */
        #particle-canvas {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -2;
            pointer-events: none;
        }
"@

$files = @("free-panels.html", "emulators.html", "free-fire-download.html", "development.html", "projects-csharp-cpp.html")

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

        # Replace old div particles-js with empty (we will put canvas before footer instead)
        $content = $content -replace '<div id="particles-js"></div>', ''
        
        # Inject CSS
        if (-not $content.Contains("#particle-canvas")) {
            $content = $content -replace '</style>', "$cssParticles`n    </style>"
        }

        # Inject Canvas Div before footer
        if (-not $content.Contains('id="particle-canvas"')) {
            $content = $content -replace '<!-- Footer -->', $initParticlesScript
        }

        # Remove old particlesJS script block
        $regex = '(?s)<script src="https://cdn.jsdelivr.net/particles.js/2.0.0/particles.min.js"></script>.*?particlesJS\(''particles-js''.*?\}\);.*?<\/script>'
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, $regex, '')

        # Inject new initParticles block
        if (-not $content.Contains("function initParticles() {")) {
            $content = $content -replace '<script src="translations.js"></script>', "$jsParticlesScript`n    <script src=`"translations.js`"></script>"
        }

        # Fix specific layout issues in free-panels.html
        if ($file -match "free-panels.html") {
            
            # The user wants the open teckit button on the right, and the card to be horizontal
            $oldCard = '(?s)<div class="download-card">\s*<div class="download-icon">\s*<i class="fab fa-whatsapp"></i>\s*<!-- Changed to WhatsApp icon -->\s*</div>\s*<h3 class="download-title"><span data-i18n="buy_title">If you want to buy, contact me</span></h3>\s*<p class="download-desc"><span data-i18n="buy_desc">Contact me directly on WhatsApp</span></p>\s*<a href="https://wa.me/212628469956" target="_blank" class="download-btn">\s*<i class="fab fa-whatsapp"></i> Chat Now\s*</a>\s*</div>'
            
            $newCard = @"
            <div class="teckit-banner" style="display: flex; justify-content: space-between; align-items: center; background: rgba(255, 255, 255, 0.05); padding: 1.5rem 2.5rem; border-radius: 12px; border: 1px solid rgba(255, 255, 255, 0.1); margin-top: 1rem; flex-wrap: wrap; gap: 1rem;">
                <div style="text-align: left;">
                    <h3 class="download-title" style="margin-bottom: 0.5rem; font-size: 1.3rem;"><span data-i18n="buy_title">If you want to buy, contact me</span></h3>
                    <p class="download-desc" style="margin-bottom: 0; font-size: 0.95rem;"><span data-i18n="buy_desc">Contact me directly on WhatsApp</span></p>
                </div>
                <div>
                    <a href="https://wa.me/212628469956" target="_blank" class="download-btn" style="padding: 0.8rem 1.8rem; margin: 0;">
                        <i class="fab fa-whatsapp"></i> Chat Now
                    </a>
                </div>
            </div>
"@
            $content = [System.Text.RegularExpressions.Regex]::Replace($content, $oldCard, $newCard)
            
            # Make sure the grid fits horizontally properly (in index.html service cards are in grid)
            # The user asked 'les button lakhrin ykono 3ard machi tool' -> buttons should be horizontal row, not stretching vertically
            # It's already grid with auto-fit minmax(300px, 1fr) so it will be horizontal if there is enough space.
            # But maybe they want standard cards. Let's make sure the downloads-grid CSS uses gap and no explicit column forcing
            # We will use display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            
            $content = $content -replace 'grid-template-columns: repeat\(auto-fit, minmax\(300px, 1fr\)\);', 'grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); align-items: stretch;'
        }
        
        [System.IO.File]::WriteAllText($file, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Updated particles and layout for $file"
    }
}
