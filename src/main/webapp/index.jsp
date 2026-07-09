<%-- 
    Document   : index
    Created on : Dec 28, 2025, 1:42:37 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta content="width=device-width, initial-scale=1.0" name="viewport" />
        <title>MapanID</title>
        <script src="https://cdn.tailwindcss.com?plugins=forms,typography"></script>
        <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&amp;display=swap"
            rel="stylesheet"
            />
        <link
            href="https://fonts.googleapis.com/icon?family=Material+Icons+Round"
            rel="stylesheet"
            />
        <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/anthropic-fonts@1.1.0/cdn/v1/css/all.css"
            />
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
                            soft: "0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03)",
                        },
                    },
                },
            };
        </script>
        <style>
            ::-webkit-scrollbar {
                width: 8px;
            }
            ::-webkit-scrollbar-track {
                background: transparent;
            }
            ::-webkit-scrollbar-thumb {
                background-color: #cbd5e1;
                border-radius: 20px;
            }
            .dark ::-webkit-scrollbar-thumb {
                background-color: #374151;
            }

            /* ===== SKEUOMORPHIC UTILITIES ===== */

            .sk-card {
                background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
                border: 1px solid #e2e8f0;
                border-top-color: #ffffff;
                border-bottom-color: #cbd5e1;
                box-shadow: 0 3px 6px rgba(0,0,0,0.07), 0 1px 2px rgba(0,0,0,0.04), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-card {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
                box-shadow: 0 3px 6px rgba(0,0,0,0.3), inset 0 1px 0 rgba(255,255,255,0.05);
            }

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

            .sk-btn-secondary {
                background: linear-gradient(180deg, #f8fafc 0%, #e2e8f0 45%, #cbd5e1 100%);
                border: 1px solid #94a3b8;
                border-top-color: #f8fafc;
                border-bottom-color: #64748b;
                box-shadow: 0 2px 4px rgba(0,0,0,0.06), inset 0 1px 0 rgba(255,255,255,0.9);
                color: #334155;
            }
            .sk-btn-secondary:hover {
                background: linear-gradient(180deg, #ffffff 0%, #e2e8f0 45%, #cbd5e1 100%);
                box-shadow: 0 4px 8px rgba(0,0,0,0.08), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .sk-btn-secondary:active {
                background: linear-gradient(180deg, #cbd5e1 0%, #94a3b8 100%);
                box-shadow: inset 0 2px 4px rgba(0,0,0,0.15);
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

            .sk-header {
                background: linear-gradient(180deg, #10B981 0%, #059669 35%, #047857 70%, #065F46 100%);
                box-shadow: 0 4px 12px rgba(5,150,105,0.2), inset 0 1px 0 rgba(255,255,255,0.15);
            }
            .dark .sk-header {
                background: linear-gradient(180deg, #065F46 0%, #022c22 100%);
                box-shadow: 0 4px 12px rgba(0,0,0,0.3), inset 0 1px 0 rgba(255,255,255,0.05);
            }

            .sk-nav {
                background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
                border: 1px solid #e2e8f0;
                border-top-color: #ffffff;
                border-bottom-color: #cbd5e1;
                box-shadow: 0 3px 6px rgba(0,0,0,0.06), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-nav {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
                box-shadow: 0 3px 6px rgba(0,0,0,0.2), inset 0 1px 0 rgba(255,255,255,0.05);
            }

            .sk-nav-link-active {
                background: linear-gradient(180deg, #f0fdf4 0%, #dcfce7 100%);
                border: 1px solid #bbf7d0;
                border-top-color: #dcfce7;
                border-bottom-color: #86efac;
                box-shadow: inset 0 1px 2px rgba(0,0,0,0.04);
            }
            .dark .sk-nav-link-active {
                background: linear-gradient(180deg, #064e3b 0%, #022c22 100%);
                border-color: #065f46;
                border-top-color: #065f46;
                border-bottom-color: #022c22;
            }

            .sk-stat {
                background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
                border: 1px solid #e2e8f0;
                border-top-color: #ffffff;
                border-bottom-color: #cbd5e1;
                box-shadow: 0 3px 6px rgba(0,0,0,0.06), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-stat {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
            }

            .sk-icon {
                background: linear-gradient(135deg, #ffffff 0%, #f0fdf4 50%, #dcfce7 100%);
                border: 1px solid #bbf7d0;
                border-top-color: #ffffff;
                border-bottom-color: #86efac;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05), inset 0 1px 0 rgba(255,255,255,0.8);
            }
            .dark .sk-icon {
                background: linear-gradient(135deg, #064e3b 0%, #022c22 100%);
                border-color: #065f46;
                border-top-color: #065f46;
                border-bottom-color: #022c22;
            }

            .sk-icon-red {
                background: linear-gradient(135deg, #ffffff 0%, #fef2f2 50%, #fecaca 100%);
                border: 1px solid #fca5a5;
                border-top-color: #ffffff;
                border-bottom-color: #f87171;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05), inset 0 1px 0 rgba(255,255,255,0.8);
            }
            .dark .sk-icon-red {
                background: linear-gradient(135deg, #7f1d1d 0%, #450a0a 100%);
                border-color: #991b1b;
                border-top-color: #991b1b;
                border-bottom-color: #450a0a;
            }

            .sk-icon-accent {
                background: linear-gradient(135deg, #ffffff 0%, #fff7ed 50%, #fed7aa 100%);
                border: 1px solid #fdba74;
                border-top-color: #ffffff;
                border-bottom-color: #fb923c;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05), inset 0 1px 0 rgba(255,255,255,0.8);
            }
            .dark .sk-icon-accent {
                background: linear-gradient(135deg, #7c2d12 0%, #431407 100%);
                border-color: #9a3412;
                border-top-color: #9a3412;
                border-bottom-color: #431407;
            }

            .sk-badge-green {
                background: linear-gradient(180deg, #f0fdf4 0%, #dcfce7 100%);
                border: 1px solid #86efac;
                box-shadow: inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-badge-green {
                background: linear-gradient(180deg, #064e3b 0%, #022c22 100%);
                border-color: #065f46;
            }

            .sk-badge-yellow {
                background: linear-gradient(180deg, #fefce8 0%, #fef9c3 100%);
                border: 1px solid #fde047;
                box-shadow: inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-badge-yellow {
                background: linear-gradient(180deg, #713f12 0%, #422006 100%);
                border-color: #a16207;
            }

            .sk-progress-track {
                background: linear-gradient(180deg, #e2e8f0 0%, #f1f5f9 100%);
                border: 1px solid #cbd5e1;
                box-shadow: inset 0 1px 3px rgba(0,0,0,0.08);
            }
            .dark .sk-progress-track {
                background: linear-gradient(180deg, #0f172a 0%, #1e293b 100%);
                border-color: #334155;
            }

            .sk-progress-fill {
                background: linear-gradient(180deg, #34D399 0%, #059669 50%, #047857 100%);
                box-shadow: inset 0 1px 0 rgba(255,255,255,0.3), 0 1px 2px rgba(0,0,0,0.1);
            }
            .dark .sk-progress-fill {
                box-shadow: inset 0 1px 0 rgba(255,255,255,0.1);
            }

            .sk-footer {
                background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
                border: 1px solid #e2e8f0;
                border-top-color: #ffffff;
                border-bottom-color: #cbd5e1;
                box-shadow: inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-footer {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
            }

            .sk-toggle-group {
                background: linear-gradient(180deg, #e2e8f0 0%, #f1f5f9 100%);
                border: 1px solid #cbd5e1;
                box-shadow: inset 0 1px 3px rgba(0,0,0,0.06);
            }
            .dark .sk-toggle-group {
                background: linear-gradient(180deg, #0f172a 0%, #1e293b 100%);
                border-color: #334155;
            }

            .sk-toggle-active {
                background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
                border: 1px solid #cbd5e1;
                border-top-color: #ffffff;
                border-bottom-color: #94a3b8;
                box-shadow: 0 1px 3px rgba(0,0,0,0.08), inset 0 1px 0 rgba(255,255,255,0.9);
            }
            .dark .sk-toggle-active {
                background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
                border-color: #334155;
                border-top-color: #475569;
                border-bottom-color: #0f172a;
            }

            .sk-avatar {
                background: linear-gradient(135deg, #34D399 0%, #059669 50%, #047857 100%);
                border: 2px solid #ffffff;
                box-shadow: 0 2px 6px rgba(0,0,0,0.15);
            }
            .dark .sk-avatar {
                border-color: #1e293b;
                box-shadow: 0 2px 6px rgba(0,0,0,0.3);
            }

            .sk-row-hover:hover {
                background: linear-gradient(90deg, #f8fafc 0%, #ffffff 100%);
            }
            .dark .sk-row-hover:hover {
                background: linear-gradient(90deg, #1e293b 0%, #0f172a 100%);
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
    <body
        class="bg-background-light dark:bg-background-dark text-text-light dark:text-text-dark font-body min-h-screen flex flex-col transition-colors duration-300"
        >
        <div class="container mx-auto px-4 sm:px-6 lg:px-8 max-w-7xl flex flex-col gap-6 py-6"
             >
            <%@ include file="layout/header.jsp" %>
            <%@ include file="layout/navbar.jsp" %>
            <!--<div class="grid grid-cols-1 lg:grid-cols-3 xl:grid-cols-4 gap-6">-->
                <div class="flex flex-col lg:flex-row gap-4 h-full">
                    <jsp:include page="layout/main.jsp" />
                    <jsp:include page="layout/sidebar.jsp" />
                </div>
                <%@ include file="layout/footer.jsp" %>
            </div>
            <script>
                // Check local storage or system preference
                if (
                        localStorage.theme === "dark" ||
                        (!("theme" in localStorage) &&
                                window.matchMedia("(prefers-color-scheme: dark)").matches)
                        ) {
                    document.documentElement.classList.add("dark");
                } else {
                    document.documentElement.classList.remove("dark");
                }
                // Simple toggle button for demo (fixed position)
                const toggleBtn = document.createElement("button");
                toggleBtn.className =
                        "fixed bottom-4 right-4 p-3 rounded-full bg-primary text-white shadow-lg z-50 hover:bg-primary-dark transition-all";
                toggleBtn.innerHTML =
                        '<span class="material-icons-round">dark_mode</span>';
                toggleBtn.onclick = () => {
                    document.documentElement.classList.toggle("dark");
                    if (document.documentElement.classList.contains("dark")) {
                        localStorage.theme = "dark";
                        toggleBtn.innerHTML =
                                '<span class="material-icons-round">light_mode</span>';
                    } else {
                        localStorage.theme = "light";
                        toggleBtn.innerHTML =
                                '<span class="material-icons-round">dark_mode</span>';
                    }
                };
                document.body.appendChild(toggleBtn);
                // Set initial icon
                if (document.documentElement.classList.contains("dark")) {
                    toggleBtn.innerHTML =
                            '<span class="material-icons-round">light_mode</span>';
                }
            </script>
    </body>
</html>
