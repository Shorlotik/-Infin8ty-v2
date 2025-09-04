// Site Configuration for infin8ty-v2.dev.progmateq.com
window.SITE_CONFIG = {
    // Domain Configuration
    domain: 'infin8ty-v2.dev.progmateq.com',
    siteUrl: 'https://infin8ty-v2.dev.progmateq.com',
    
    // Site Information
    siteName: 'Infin8ty',
    siteDescription: 'Advanced Payment Solutions',
    siteKeywords: 'payment processing, fintech, payment gateway, Infin8ty',
    
    // Contact Information
    contact: {
        email: 'hello@infin8ty.com',
        phone: '+1 (555) 123-4567',
        address: '123 Innovation Drive, Tech City, TC 12345'
    },
    
    // Social Media
    social: {
        twitter: 'https://twitter.com/infin8ty',
        linkedin: 'https://linkedin.com/company/infin8ty',
        github: 'https://github.com/infin8ty'
    },
    
    // SEO Meta Tags
    meta: {
        author: 'Infin8ty Team',
        robots: 'index, follow',
        viewport: 'width=device-width, initial-scale=1.0'
    },
    
    // API Endpoints (if needed)
    api: {
        baseUrl: 'https://api.infin8ty-v2.dev.progmateq.com',
        contactEndpoint: '/api/contact',
        newsletterEndpoint: '/api/newsletter'
    },
    
    // Feature Flags
    features: {
        analytics: true,
        contactForm: true,
        newsletter: false,
        chat: false
    }
};

// Environment detection
window.ENV = {
    isDevelopment: window.location.hostname.includes('dev.progmateq.com'),
    isProduction: window.location.hostname === 'infin8ty-v2.dev.progmateq.com',
    isLocal: window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1'
};

// Console info for development
if (window.ENV.isDevelopment) {
    console.log('🚀 Infin8ty Site Configuration Loaded');
    console.log('Domain:', window.SITE_CONFIG.domain);
    console.log('Environment:', window.ENV);
}
