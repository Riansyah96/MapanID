<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<main class="flex-grow sk-card rounded-xl p-6">
    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <div class="sk-stat p-5 rounded-xl flex items-center justify-between">
            <div>
                <p class="text-sm text-muted-light dark:text-muted-dark">Pemasukan</p>
                <h3 class="text-xl font-bold mt-1 text-text-light dark:text-text-dark">
                    Rp <fmt:formatNumber value="${totalPemasukan}" pattern="#,##0" />
                </h3>
            </div>
            <div class="p-3 sk-icon text-primary">
                <span class="material-icons-round">attach_money</span>
            </div>
        </div>
        <div class="sk-stat p-5 rounded-xl flex items-center justify-between">
            <div>
                <p class="text-sm text-muted-light dark:text-muted-dark">Pengeluaran</p>
                <h3 class="text-xl font-bold mt-1 text-text-light dark:text-text-dark">
                    Rp <fmt:formatNumber value="${totalPengeluaran}" pattern="#,##0" />
                </h3>
            </div>
            <div class="p-3 sk-icon-red text-accent-red">
                <span class="material-icons-round">shopping_bag</span>
            </div>
        </div>
        <div class="sk-stat p-5 rounded-xl flex items-center justify-between">
            <div>
                <p class="text-sm text-muted-light dark:text-muted-dark">Saldo</p>
                <h3 class="text-xl font-bold mt-1 text-text-light dark:text-text-dark">
                    Rp <fmt:formatNumber value="${saldo}" pattern="#,##0" />
                </h3>
            </div>
            <div class="p-3 sk-icon text-primary">
                <span class="material-icons-round">account_balance_wallet</span>
            </div>
        </div>
    </div>

    <section class="sk-card p-6 rounded-xl mt-6">
        <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-semibold text-text-light dark:text-text-dark">
                Transaksi Terbaru
            </h2>
            <a href="${pageContext.request.contextPath}/riwayat" class="text-sm text-primary hover:underline font-medium">Lihat Semua</a>
        </div>
        <div class="space-y-4">
            <c:forEach var="t" items="${recentTransaksiList}">
                <div class="flex items-center justify-between p-3 sk-row-hover rounded-lg transition-colors cursor-pointer group">
                    <div class="flex items-center gap-4">
                        <div class="w-10 h-10 rounded-full ${t.kategori.tipe == 'PEMASUKAN' ? 'sk-icon text-primary' : 'sk-icon-accent text-accent'} group-hover:scale-110 transition-transform">
                            <span class="material-icons-round text-lg">
                                ${t.kategori.tipe == 'PEMASUKAN' ? 'arrow_downward' : 'arrow_upward'}
                            </span>
                        </div>
                        <div>
                            <p class="font-medium text-text-light dark:text-text-dark">${t.keterangan}</p>
                            <p class="text-xs text-muted-light dark:text-muted-dark">${t.kategori.namaKategori} &middot; ${t.tanggal}</p>
                        </div>
                    </div>
                    <span class="font-bold ${t.kategori.tipe == 'PEMASUKAN' ? 'text-accent-green' : 'text-text-light dark:text-text-dark'}">
                        ${t.kategori.tipe == 'PEMASUKAN' ? '+' : '-'}Rp <fmt:formatNumber value="${t.jumlah}" pattern="#,##0" />
                    </span>
                </div>
            </c:forEach>
            <c:if test="${empty recentTransaksiList}">
                <div class="text-center py-8 text-muted-light dark:text-muted-dark">
                    Belum ada transaksi. <a href="${pageContext.request.contextPath}/transaksi" class="text-primary hover:underline">Buat sekarang</a>
                </div>
            </c:if>
        </div>
    </section>
</main>
