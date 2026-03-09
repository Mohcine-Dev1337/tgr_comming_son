// Default language (from localStorage if exists, else 'en')
let currentLang = localStorage.getItem('site_lang') || 'en';

function changeLanguage(langCode) {
    if (!translations[langCode]) {
        console.warn("Language " + langCode + " not found!");
        return;
    }
    
    currentLang = langCode;
    localStorage.setItem('site_lang', currentLang);
    
    // Set RTL direction if Arabic is selected
    if (langCode === 'ar') {
        document.documentElement.setAttribute('dir', 'rtl');
        document.documentElement.setAttribute('lang', 'ar');
    } else {
        document.documentElement.removeAttribute('dir');
        document.documentElement.setAttribute('lang', langCode);
    }
    
    // Update Dropdown Selection UI across all selects
    const selects = document.querySelectorAll('.lang-switcher select');
    selects.forEach(select => {
        select.value = langCode;
    });

    // Update Text Elements
    applyTranslations();
}

function applyTranslations() {
    const elementsToTranslate = document.querySelectorAll('[data-i18n]');
    const langData = translations[currentLang];
    
    if(!langData) return;

    elementsToTranslate.forEach(el => {
        const key = el.getAttribute('data-i18n');
        if (langData[key]) {
            // we use innerHTML here as some translations contain <br> tags
            el.innerHTML = langData[key];
        }
    });

    // Handle Title Page dynamically
    if(langData['hero_title']) {
       const isHome = window.location.pathname.endsWith('index.html') || window.location.pathname === '/' || window.location.pathname === '';
       if (isHome) {
            document.title = langData['hero_title'] + " - ISHOW TGR CLUB";
       }
    }
}

// On page load Initialize
document.addEventListener("DOMContentLoaded", () => {
    // If not EN, trigger change to initiate RTL and inject strings
    if (currentLang !== 'en') {
        changeLanguage(currentLang);
    } else {
       // ensure dropdown shows correct even if it's default EN
       const selects = document.querySelectorAll('.lang-switcher select');
       selects.forEach(select => {
            select.value = 'en';
       });
    }
});
