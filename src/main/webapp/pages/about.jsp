<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div id="about-app" class="space-y-6 max-w-5xl mx-auto">

    <!-- ========== HERO ========== -->
    <div class="relative overflow-hidden rounded-2xl sk-banner p-8 sm:p-10">
        <div class="absolute inset-0">
            <div class="absolute top-0 right-0 w-72 h-72 bg-white/10 rounded-full blur-3xl pointer-events-none"></div>
            <div class="absolute bottom-0 left-0 w-96 h-96 bg-white/5 rounded-full blur-3xl pointer-events-none"></div>
        </div>
        <div class="relative flex flex-col sm:flex-row items-center gap-6 sm:gap-8">
            <div class="w-24 h-24 sm:w-28 sm:h-28 rounded-2xl bg-gradient-to-br from-emerald-400 to-emerald-700 flex items-center justify-center shadow-[0_8px_24px_rgba(5,150,105,0.3),inset_0_1px_0_rgba(255,255,255,0.2)] ring-2 ring-white/20 shrink-0">
                <span class="text-3xl sm:text-4xl font-bold text-white">AR</span>
            </div>
            <div class="text-center sm:text-left flex-1">
                <p class="text-emerald-200/80 text-sm font-medium" data-key="hero.greeting">Halo! Saya</p>
                <h1 class="text-2xl sm:text-3xl lg:text-4xl font-bold text-white mt-0.5 tracking-tight" data-key="hero.name">Arief Rachman Apriansyah</h1>
                <p class="text-emerald-200/80 text-sm sm:text-base mt-1.5 max-w-2xl" data-key="hero.tagline">Mahasiswa Teknik Informatika | Fullstack Developer | DevOps &amp; Cybersecurity Enthusiast</p>
                <p class="text-white/60 text-sm mt-3 max-w-xl leading-relaxed" data-key="hero.desc">Seorang developer yang tidak hanya fokus pada penulisan kode yang fungsional, tetapi juga memastikan infrastruktur aplikasi berjalan dengan aman, efisien, dan siap pakai.</p>
            </div>
            <button onclick="toggleLang()" class="flex items-center gap-2 px-4 py-2 rounded-xl bg-white/10 backdrop-blur-sm border border-white/20 hover:bg-white/20 transition-all shrink-0">
                <span class="material-icons-round text-white/80 text-lg">translate</span>
                <span class="text-sm font-medium text-white/90" id="lang-label">EN</span>
            </button>
        </div>
    </div>

    <!-- ========== STATS ========== -->
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-3">
        <div class="p-4 sm:p-5 rounded-xl sk-card text-center">
            <p class="font-bold text-primary text-3xl sm:text-4xl">6+</p>
            <p class="text-xs sm:text-sm text-muted-light dark:text-muted-dark mt-0.5" data-key="stats.0.label">Bidang Keahlian</p>
        </div>
        <div class="p-4 sm:p-5 rounded-xl sk-card text-center">
            <p class="font-bold text-primary text-2xl sm:text-3xl">1+</p>
            <p class="text-xs sm:text-sm text-muted-light dark:text-muted-dark mt-0.5" data-key="stats.1.label">Sertifikasi</p>
        </div>
        <div class="p-4 sm:p-5 rounded-xl sk-card text-center">
            <p class="font-bold text-primary text-2xl sm:text-3xl">10+</p>
            <p class="text-xs sm:text-sm text-muted-light dark:text-muted-dark mt-0.5" data-key="stats.2.label">Framework</p>
        </div>
        <div class="p-4 sm:p-5 rounded-xl sk-card text-center">
            <p class="font-bold text-primary text-2xl sm:text-3xl">20+</p>
            <p class="text-xs sm:text-sm text-muted-light dark:text-muted-dark mt-0.5" data-key="stats.3.label">Project</p>
        </div>
    </div>

    <!-- ========== OVERVIEW + TECH STACK ========== -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 sk-card-raised rounded-xl p-6">
            <div class="flex items-center gap-2.5 mb-5">
                <div class="w-9 h-9 rounded-xl sk-icon text-primary flex items-center justify-center">
                    <span class="material-icons-round text-lg">school</span>
                </div>
                <div>
                    <h2 class="font-semibold text-text-light dark:text-text-dark" data-key="sections.overview">Tentang Saya</h2>
                    <p class="text-xs text-muted-light dark:text-muted-dark" data-key="sections.overviewDesc">Menjembatani pengembangan aplikasi dengan infrastruktur yang aman dan efisien.</p>
                </div>
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700">
                    <div class="flex items-center gap-2 mb-2">
                        <span class="material-icons-round text-primary text-base">menu_book</span>
                        <h3 class="text-sm font-medium text-gray-700 dark:text-gray-300" data-key="edu.title">Pendidikan</h3>
                    </div>
                    <p class="text-sm text-gray-900 dark:text-white font-medium" data-key="edu.major">Teknik Informatika</p>
                    <p class="text-xs text-gray-500 dark:text-gray-400 mt-0.5" data-key="edu.focus">Fokus: Web Development, DevOps &amp; Keamanan Siber</p>
                </div>
                <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700">
                    <div class="flex items-center gap-2 mb-2">
                        <span class="material-icons-round text-primary text-base">work</span>
                        <h3 class="text-sm font-medium text-gray-700 dark:text-gray-300" data-key="interest.title">Minat Riset</h3>
                    </div>
                    <p class="text-sm text-gray-900 dark:text-white font-medium" data-key="interest.field">Fullstack Engineering</p>
                    <p class="text-xs text-gray-500 dark:text-gray-400 mt-0.5" data-key="interest.detail">Cloud Infrastructure &#8226; Cybersecurity &#8226; Automation</p>
                </div>
            </div>
        </div>

        <div class="sk-card-raised rounded-xl p-6 bg-gradient-to-br from-emerald-50 to-emerald-100 dark:from-emerald-900/20 dark:to-emerald-800/20 border-emerald-200 dark:border-emerald-800">
            <div class="h-full flex flex-col items-center justify-center text-center space-y-3 py-4">
                <div class="w-14 h-14 rounded-2xl bg-emerald-100 dark:bg-emerald-900/30 flex items-center justify-center ring-1 ring-emerald-200 dark:ring-emerald-800">
                    <span class="material-icons-round text-primary text-3xl">terminal</span>
                </div>
                <div>
                    <p class="text-sm font-semibold text-text-light dark:text-text-dark" data-key="techstack.title">Tech Stack Utama</p>
                    <p class="text-xs text-muted-light dark:text-muted-dark mt-1" data-key="techstack.line1">React &#8226; Next.js &#8226; TypeScript</p>
                    <p class="text-xs text-muted-light dark:text-muted-dark" data-key="techstack.line2">Express.js &#8226; Docker &#8226; Linux</p>
                </div>
            </div>
        </div>
    </div>

    <!-- ========== SKILLS ========== -->
    <div class="sk-card-raised rounded-xl p-6">
        <div class="flex items-center gap-2.5 mb-5">
            <div class="w-9 h-9 rounded-xl sk-icon text-primary flex items-center justify-center">
                <span class="material-icons-round text-lg">code</span>
            </div>
            <div>
                <h2 class="font-semibold text-text-light dark:text-text-dark" data-key="sections.skills">Keahlian Utama</h2>
                <p class="text-xs text-muted-light dark:text-muted-dark" data-key="skills.subtitle">6 bidang keahlian yang dikuasai</p>
            </div>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">

            <!-- Frontend -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-sky-100 dark:bg-sky-900/30 text-sky-600 dark:text-sky-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">code</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Frontend</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">React</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Next.js</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">TypeScript</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Tailwind CSS</span>
                </div>
            </div>

            <!-- Backend -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-emerald-100 dark:bg-emerald-900/30 text-emerald-600 dark:text-emerald-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">dns</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Backend</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Express.js</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Node.js</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">REST API</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">JWT</span>
                </div>
            </div>

            <!-- Database -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-violet-100 dark:bg-violet-900/30 text-violet-600 dark:text-violet-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">storage</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Database</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">SQL</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">MySQL</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">PostgreSQL</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">MongoDB</span>
                </div>
            </div>

            <!-- DevOps -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-orange-100 dark:bg-orange-900/30 text-orange-600 dark:text-orange-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">build</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">DevOps</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Docker</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">GitHub Actions</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">CI/CD</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Linux</span>
                </div>
            </div>

            <!-- Sistem & Jaringan -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-rose-100 dark:bg-rose-900/30 text-rose-600 dark:text-rose-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">language</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Sistem &amp; Jaringan</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Ubuntu Server</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Fedora</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">MikroTik</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">MTCNA</span>
                </div>
            </div>

            <!-- Keamanan -->
            <div class="p-4 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:border-primary/30 dark:hover:border-primary/30 transition-colors">
                <div class="flex items-center gap-2.5 mb-3">
                    <div class="w-8 h-8 rounded-lg bg-red-100 dark:bg-red-900/30 text-red-600 dark:text-red-400 flex items-center justify-center">
                        <span class="material-icons-round text-base">security</span>
                    </div>
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Keamanan</span>
                </div>
                <div class="flex flex-wrap gap-1.5">
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Penetration Testing</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Ethical Hacking</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Audit Keamanan</span>
                    <span class="inline-flex px-2 py-0.5 rounded text-[11px] font-medium sk-badge-green text-green-800 dark:text-green-300">Enkripsi</span>
                </div>
            </div>

        </div>
    </div>

    <!-- ========== CERTIFICATIONS + CONTACT ========== -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 sk-card-raised rounded-xl p-6">
            <div class="flex items-center gap-2.5 mb-5">
                <div class="w-9 h-9 rounded-xl sk-icon text-primary flex items-center justify-center">
                    <span class="material-icons-round text-lg">verified</span>
                </div>
                <div>
                    <h2 class="font-semibold text-text-light dark:text-text-dark" data-key="sections.certs">Sertifikasi</h2>
                    <p class="text-xs text-muted-light dark:text-muted-dark" data-key="certs.subtitle">Sertifikasi resmi yang dimiliki</p>
                </div>
            </div>
            <div class="space-y-3">
                <div class="p-4 sm:p-5 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 flex items-start gap-4 hover:border-amber-300 dark:hover:border-amber-700 transition-colors">
                    <div class="w-11 h-11 rounded-xl bg-amber-100 dark:bg-amber-900/30 flex items-center justify-center shrink-0">
                        <span class="material-icons-round text-amber-600 dark:text-amber-400 text-xl">language</span>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-sm font-medium text-text-light dark:text-text-dark">MikroTik Certified Network Associate (MTCNA)</p>
                        <div class="flex items-center gap-2 mt-1.5">
                            <span class="inline-flex px-2 py-0.5 rounded text-xs font-medium sk-badge-yellow text-yellow-800 dark:text-yellow-300">MikroTik</span>
                            <span class="text-xs text-muted-light dark:text-muted-dark">2024</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="sk-card-raised rounded-xl p-6">
            <div class="flex items-center gap-2.5 mb-5">
                <div class="w-9 h-9 rounded-xl sk-icon text-primary flex items-center justify-center">
                    <span class="material-icons-round text-lg">mail</span>
                </div>
                <div>
                    <h2 class="font-semibold text-text-light dark:text-text-dark" data-key="sections.contact">Kontak &amp; Media</h2>
                    <p class="text-xs text-muted-light dark:text-muted-dark" data-key="contact.subtitle">3 platform</p>
                </div>
            </div>
            <div class="space-y-3">
                <a href="mailto:arkalbojong@gmail.com" class="flex items-center gap-3 p-3.5 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:bg-emerald-50 dark:hover:bg-emerald-900/10 hover:border-primary/30 dark:hover:border-primary/30 transition-all group">
                    <div class="w-9 h-9 rounded-lg sk-icon text-primary flex items-center justify-center group-hover:scale-110 transition-transform">
                        <span class="material-icons-round text-base">mail</span>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-xs text-muted-light dark:text-muted-dark">Email</p>
                        <p class="text-sm font-medium text-text-light dark:text-text-dark truncate">arkalbojong@gmail.com</p>
                    </div>
                    <span class="material-icons-round text-muted-light dark:text-muted-dark group-hover:text-primary group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all text-base">open_in_new</span>
                </a>

                <a href="https://github.com/Riansyah96" target="_blank" rel="noopener noreferrer" class="flex items-center gap-3 p-3.5 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:bg-emerald-50 dark:hover:bg-emerald-900/10 hover:border-primary/30 dark:hover:border-primary/30 transition-all group">
                    <div class="w-9 h-9 rounded-lg sk-icon text-primary flex items-center justify-center group-hover:scale-110 transition-transform">
                        <span class="material-icons-round text-base">code</span>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-xs text-muted-light dark:text-muted-dark">GitHub</p>
                        <p class="text-sm font-medium text-text-light dark:text-text-dark truncate">github.com/Riansyah96</p>
                    </div>
                    <span class="material-icons-round text-muted-light dark:text-muted-dark group-hover:text-primary group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all text-base">open_in_new</span>
                </a>

                <a href="#" class="flex items-center gap-3 p-3.5 rounded-xl bg-gray-50 dark:bg-gray-800 border border-gray-100 dark:border-gray-700 hover:bg-emerald-50 dark:hover:bg-emerald-900/10 hover:border-primary/30 dark:hover:border-primary/30 transition-all group">
                    <div class="w-9 h-9 rounded-lg sk-icon text-primary flex items-center justify-center group-hover:scale-110 transition-transform">
                        <span class="material-icons-round text-base">person</span>
                    </div>
                    <div class="flex-1 min-w-0">
                        <p class="text-xs text-muted-light dark:text-muted-dark">LinkedIn</p>
                        <p class="text-sm font-medium text-text-light dark:text-text-dark truncate">Arief Rachman Apriansyah</p>
                    </div>
                    <span class="material-icons-round text-muted-light dark:text-muted-dark group-hover:text-primary group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all text-base">open_in_new</span>
                </a>
            </div>
        </div>
    </div>

</div>

<script>
(function () {
    const langData = {
        id: {
            "hero.greeting": "Halo! Saya",
            "hero.name": "Arief Rachman Apriansyah",
            "hero.tagline": "Mahasiswa Teknik Informatika | Fullstack Developer | DevOps & Cybersecurity Enthusiast",
            "hero.desc": "Seorang developer yang tidak hanya fokus pada penulisan kode yang fungsional, tetapi juga memastikan infrastruktur aplikasi berjalan dengan aman, efisien, dan siap pakai.",
            "sections.overview": "Tentang Saya",
            "sections.overviewDesc": "Menjembatani pengembangan aplikasi dengan infrastruktur yang aman dan efisien.",
            "sections.skills": "Keahlian Utama",
            "skills.subtitle": "6 bidang keahlian yang dikuasai",
            "sections.certs": "Sertifikasi",
            "certs.subtitle": "Sertifikasi resmi yang dimiliki",
            "sections.contact": "Kontak & Media",
            "contact.subtitle": "3 platform",
            "edu.title": "Pendidikan",
            "edu.major": "Teknik Informatika",
            "edu.focus": "Fokus: Web Development, DevOps & Keamanan Siber",
            "interest.title": "Minat Riset",
            "interest.field": "Fullstack Engineering",
            "interest.detail": "Cloud Infrastructure \u2022 Cybersecurity \u2022 Automation",
            "techstack.title": "Tech Stack Utama",
            "techstack.line1": "React \u2022 Next.js \u2022 TypeScript",
            "techstack.line2": "Express.js \u2022 Docker \u2022 Linux",
            "stats.0.label": "Bidang Keahlian",
            "stats.1.label": "Sertifikasi",
            "stats.2.label": "Framework",
            "stats.3.label": "Project",
        },
        en: {
            "hero.greeting": "Hi! I am",
            "hero.name": "Arief Rachman Apriansyah",
            "hero.tagline": "Information Technology Student | Fullstack Developer | DevOps & Cybersecurity Enthusiast",
            "hero.desc": "I bridge the gap between building dynamic applications and ensuring they are deployed securely and efficiently.",
            "sections.overview": "About Me",
            "sections.overviewDesc": "Bridging application development with secure, efficient infrastructure.",
            "sections.skills": "Core Skills",
            "skills.subtitle": "6 areas of expertise",
            "sections.certs": "Certifications",
            "certs.subtitle": "Official certifications held",
            "sections.contact": "Contact & Links",
            "contact.subtitle": "3 platforms",
            "edu.title": "Education",
            "edu.major": "Information Technology",
            "edu.focus": "Focus: Web Development, DevOps & Cybersecurity",
            "interest.title": "Research Interest",
            "interest.field": "Fullstack Engineering",
            "interest.detail": "Cloud Infrastructure \u2022 Cybersecurity \u2022 Automation",
            "techstack.title": "Main Tech Stack",
            "techstack.line1": "React \u2022 Next.js \u2022 TypeScript",
            "techstack.line2": "Express.js \u2022 Docker \u2022 Linux",
            "stats.0.label": "Expertise Areas",
            "stats.1.label": "Certifications",
            "stats.2.label": "Frameworks",
            "stats.3.label": "Projects",
        }
    };

    var currentLang = "id";

    window.toggleLang = function () {
        currentLang = currentLang === "id" ? "en" : "id";
        var data = langData[currentLang];
        document.querySelectorAll("[data-key]").forEach(function (el) {
            var key = el.getAttribute("data-key");
            if (data[key]) el.textContent = data[key];
        });
        document.getElementById("lang-label").textContent = currentLang === "id" ? "EN" : "ID";
    };
})();
</script>
