<%-- 
    Document   : login
    Created on : Jan 12, 2026, 8:55:51 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en"><head>
        <meta charset="utf-8"/>
        <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
        <title>MapanID</title>
        <script src="https://cdn.tailwindcss.com?plugins=forms,typography"></script>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&amp;display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Round" rel="stylesheet"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/anthropic-fonts@1.1.0/cdn/v1/css/all.css"/>
        <script>
            tailwind.config = {
                darkMode: "class",
                theme: {
                    extend: {
                        colors: {
                            primary: "#059669", // Emerald-600 – Deep Forest Green
                            "primary-dark": "#047857", // Emerald-700
                            "primary-light": "#10B981", // Emerald-500
                            secondary: "#34D399", // Emerald-400 – Mint/Sage Green
                            "secondary-dark": "#10B981", // Emerald-500
                            "accent": "#F97316", // Orange-500 – Coral/Bright Orange
                            "accent-dark": "#EA580C", // Orange-600
                            "background-light": "#F1F5F9", // Slate-100 – Light Gray
                            "background-dark": "#111827", // Gray-900
                            "surface-light": "#FFFFFF",
                            "surface-dark": "#1F2937",
                            "text-light": "#1F2937",
                            "text-dark": "#F9FAFB",
                            "muted-light": "#6B7280",
                            "muted-dark": "#9CA3AF",
                            "accent-green": "#059669",
                            "accent-red": "#EF4444",
                        },
                        fontFamily: {
                            display: ["Anthropic Serif", "Georgia", "serif"],
                            body: ["Anthropic Sans", "Inter", "sans-serif"],
                        },
                        borderRadius: {
                            DEFAULT: "0.5rem",
                            xl: "1rem",
                            "2xl": "1.5rem",
                        },
                        boxShadow: {
                            'soft': '0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03)',
                            'card': '0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05)',
                        }
                    },
                },
            };
        </script>
        <style>
            .sk-card-raised {
                background: linear-gradient(180deg, #ffffff 0%, #f1f5f9 100%);
                border: 1px solid #e2e8f0;
                border-top-color: #ffffff;
                border-bottom-color: #94a3b8;
                box-shadow: 0 4px 8px rgba(0,0,0,0.08), 0 2px 4px rgba(0,0,0,0.04), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-card-raised {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
                box-shadow: 0 4px 8px rgba(0,0,0,0.3), inset 0 1px 0 rgba(255,255,255,0.05);
            }

            .sk-btn {
                position: relative;
                background: linear-gradient(180deg, #10B981 0%, #059669 45%, #047857 100%);
                border: 1px solid #047857;
                border-top-color: #34D399;
                border-bottom-color: #065F46;
                box-shadow: 0 4px 8px rgba(5,150,105,0.25), 0 1px 2px rgba(0,0,0,0.1), inset 0 1px 0 rgba(255,255,255,0.25);
                text-shadow: 0 1px 1px rgba(0,0,0,0.2);
                transition: all 0.1s ease;
            }
            .sk-btn:hover {
                background: linear-gradient(180deg, #34D399 0%, #10B981 45%, #059669 100%);
                box-shadow: 0 6px 12px rgba(5,150,105,0.3), 0 2px 4px rgba(0,0,0,0.1), inset 0 1px 0 rgba(255,255,255,0.3);
                transform: translateY(-1px);
            }
            .sk-btn:active {
                background: linear-gradient(180deg, #047857 0%, #065F46 100%);
                border-top-color: #065F46;
                border-bottom-color: #047857;
                box-shadow: inset 0 2px 6px rgba(0,0,0,0.25), 0 1px 2px rgba(0,0,0,0.05);
                transform: translateY(1px);
            }
            .dark .sk-btn {
                box-shadow: 0 4px 8px rgba(0,0,0,0.3), inset 0 1px 0 rgba(255,255,255,0.15);
            }

            .sk-input {
                background: linear-gradient(180deg, #f1f5f9 0%, #ffffff 8%);
                border: 1px solid #cbd5e1;
                border-top-color: #94a3b8;
                border-bottom-color: #e2e8f0;
                box-shadow: inset 0 2px 4px rgba(0,0,0,0.05), inset 0 1px 2px rgba(0,0,0,0.03);
                transition: all 0.2s ease;
            }
            .sk-input:focus {
                background: linear-gradient(180deg, #f0fdf4 0%, #ffffff 8%);
                border-color: #059669;
                box-shadow: inset 0 2px 4px rgba(0,0,0,0.05), 0 0 0 3px rgba(5,150,105,0.15);
            }
            .dark .sk-input {
                background: linear-gradient(180deg, #0f172a 0%, #1e293b 8%);
                border-color: #334155;
                border-top-color: #1e293b;
                border-bottom-color: #475569;
                box-shadow: inset 0 2px 4px rgba(0,0,0,0.3);
            }

            .sk-banner {
                background: linear-gradient(180deg, #059669 0%, #047857 40%, #065F46 100%);
                box-shadow: 0 4px 12px rgba(5,150,105,0.2), inset 0 1px 0 rgba(255,255,255,0.1);
            }
            .dark .sk-banner {
                box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            }

            h1, h2, h3, h4, h5, h6 {
                font-family: 'Anthropic Serif', Georgia, 'Times New Roman', serif;
            }
        </style>
    </head>
    <body class="bg-gray-50 dark:bg-background-dark font-body min-h-screen flex items-center justify-center p-4 sm:p-6 lg:p-8 transition-colors duration-300 relative overflow-hidden">
        <div class="absolute inset-0 overflow-hidden pointer-events-none">
            <div class="absolute -top-[10%] -left-[10%] w-[50%] h-[50%] bg-emerald-400/20 rounded-full blur-[100px] animate-pulse"></div>
            <div class="absolute top-[20%] right-[-10%] w-[40%] h-[40%] bg-teal-500/20 rounded-full blur-[100px]"></div>
            <div class="absolute -bottom-[10%] left-[20%] w-[30%] h-[30%] bg-emerald-300/20 rounded-full blur-[100px]"></div>
        </div>
        <div class="w-full max-w-md sk-card-raised rounded-2xl p-8 sm:p-10 relative z-10 backdrop-blur-sm">
            <div class="flex flex-col items-center mb-8">
                <div class="w-14 h-14 bg-gradient-to-br from-primary to-primary-dark rounded-xl shadow-lg flex items-center justify-center text-white mb-4 transform rotate-3 hover:rotate-6 transition-transform duration-300">
                    <span class="material-icons-round text-3xl">account_balance</span>
                </div>
                <h1 class="text-2xl font-bold text-text-light dark:text-text-dark tracking-tight">MapanID</h1>
                <p class="text-muted-light dark:text-muted-dark text-sm mt-2 text-center">Welcome back! Please enter your details.</p>
            </div>

            <% if ("true".equals(request.getParameter("registered"))) { %>
                <div class="mb-4 p-3 rounded-lg bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 text-sm text-green-700 dark:text-green-300 flex items-center gap-2">
                    <span class="material-icons-round text-base">check_circle</span>
                    Akun berhasil dibuat! Silakan masuk.
                </div>
            <% } else if (request.getAttribute("error") != null) { %>
                <div class="mb-4 p-3 rounded-lg bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 text-sm text-red-700 dark:text-red-300 flex items-center gap-2">
                    <span class="material-icons-round text-base">error_outline</span>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form class="space-y-5" method="post" action="${pageContext.request.contextPath}/login">
                <div>
                    <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-1.5" for="email">Username</label>
                    <div class="relative">
                        <span class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-muted-light dark:text-muted-dark">
                            <span class="material-icons-round text-lg">mail_outline</span>
                        </span>
                        <input class="w-full pl-10 pr-4 py-2.5 sk-input rounded-lg text-sm text-text-light dark:text-text-dark" id="username" placeholder="Username" required name="username" required="" type="text"/>
                    </div>
                </div>
                <div>
                    <div class="flex justify-between items-center mb-1.5">
                        <label class="block text-sm font-medium text-text-light dark:text-text-dark" for="password">Password</label>
                    </div>
                    <div class="relative">
                        <span class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-muted-light dark:text-muted-dark">
                            <span class="material-icons-round text-lg">lock_outline</span>
                        </span>
                        <input class="w-full pl-10 pr-4 py-2.5 sk-input rounded-lg text-sm text-text-light dark:text-text-dark" id="password" placeholder="••••••••" required name="password" type="password"/>
                    </div>
                    <div class="flex justify-end mt-2">
                        <a class="text-xs font-medium text-primary hover:text-primary-dark hover:underline transition-colors" href="#">Forgot Password?</a>
                    </div>
                </div>
                <button class="w-full sk-btn text-white font-semibold py-2.5 rounded-lg mt-2" type="submit">
                    Sign In
                </button>
            </form>
            <div class="mt-8 pt-6 border-t border-gray-100 dark:border-gray-700 text-center">
                <p class="text-sm text-muted-light dark:text-muted-dark">
                    Don't have an account? 
                    <a class="font-semibold text-primary hover:text-primary-dark transition-colors ml-1" href="${pageContext.request.contextPath}/register">Create an account</a>
                </p>
            </div>
        </div>
        <div class="absolute bottom-6 text-xs text-muted-light/50 dark:text-muted-dark/30 text-center w-full">
            © 2023 MapanID. All rights reserved.
        </div>
        <script>
            // Check local storage or system preference
            if (localStorage.theme === 'dark' || (!('theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
                document.documentElement.classList.add('dark')
            } else {
                document.documentElement.classList.remove('dark')
            }
            // Simple toggle button
            const toggleBtn = document.createElement('button');
            toggleBtn.className = 'fixed top-4 right-4 p-2 rounded-full bg-white/10 dark:bg-black/20 text-muted-light dark:text-muted-dark hover:bg-white/20 dark:hover:bg-black/40 backdrop-blur-md border border-gray-200/20 transition-all z-50';
            toggleBtn.innerHTML = '<span class="material-icons-round text-xl">dark_mode</span>';
            toggleBtn.onclick = () => {
                document.documentElement.classList.toggle('dark');
                if (document.documentElement.classList.contains('dark')) {
                    localStorage.theme = 'dark';
                    toggleBtn.innerHTML = '<span class="material-icons-round text-xl">light_mode</span>';
                } else {
                    localStorage.theme = 'light';
                    toggleBtn.innerHTML = '<span class="material-icons-round text-xl">dark_mode</span>';
                }
            };
            document.body.appendChild(toggleBtn);
            // Set initial icon
            if (document.documentElement.classList.contains('dark')) {
                toggleBtn.innerHTML = '<span class="material-icons-round text-xl">light_mode</span>';
            }
        </script>

    </body>
</html>
