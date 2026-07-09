<%@ page import="model.User" %>
<%
    User hdrUser = (User) session.getAttribute("user");
    String nama = (hdrUser != null) ? hdrUser.getNamaLengkap() : "Pengguna";
%>
<header
    class="w-full sk-header rounded-2xl p-6 sm:p-10 relative overflow-hidden"
    >
    <div
        class="absolute top-0 right-0 -mt-10 -mr-10 w-64 h-64 bg-white opacity-10 rounded-full blur-3xl pointer-events-none"
        ></div>
    <div
        class="absolute bottom-0 left-0 -mb-10 -ml-10 w-40 h-40 bg-white/10 rounded-full blur-2xl pointer-events-none"
        ></div>
    <div
        class="relative z-10 flex flex-col md:flex-row justify-between items-start md:items-center gap-4"
        >
        <div>
            <h1 class="text-3xl md:text-4xl font-bold text-white mb-2">
                Selamat Datang, <%= nama %>!
            </h1>
            <p class="text-emerald-100 text-lg">
                Ayo Catat Transaksi Keuangan agar tidak boros.
            </p>
        </div>
        <div class="flex items-center gap-4">
            <div
                class="bg-white/20 backdrop-blur-md rounded-xl p-4 text-white border border-white/10"
                >
                <span class="text-sm text-emerald-100 block">Total Balance</span>
                <span class="text-2xl font-bold">Rp ${saldo != null ? saldo : '0'}</span>
            </div>
        </div>
    </div>
</header>