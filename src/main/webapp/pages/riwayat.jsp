<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<main class="flex-grow sk-card rounded-xl p-6">
    <div class="flex justify-between items-center mb-6">
        <h2 class="text-xl font-bold text-gray-900 dark:text-white flex items-center gap-2">
            <span class="material-icons-round text-primary">history</span>
            Riwayat Transaksi
        </h2>
    </div>
    <div class="relative w-full mb-6">
        <span class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
            <span class="material-icons-round text-gray-400">search</span>
        </span>
        <input class="pl-10 block w-full sk-input rounded-lg text-gray-900 dark:text-white" placeholder="Cari transaksi..." type="text" id="searchInput" onkeyup="filterTable()" />
    </div>
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse" id="transaksiTable">
            <thead>
                <tr class="text-gray-500 dark:text-gray-400 text-xs uppercase border-b border-gray-100 dark:border-gray-700">
                    <th class="py-3 font-semibold">Tanggal</th>
                    <th class="py-3 font-semibold">Keterangan</th>
                    <th class="py-3 font-semibold">Kategori</th>
                    <th class="py-3 font-semibold text-right">Jumlah</th>
                </tr>
            </thead>
            <tbody class="text-sm">
                <c:forEach var="t" items="${transaksiList}">
                    <tr class="border-b border-gray-100 dark:border-gray-700/50 sk-row-hover transition-colors">
                        <td class="py-4 text-gray-500 dark:text-gray-400 whitespace-nowrap">
                            ${t.tanggal}
                        </td>
                        <td class="py-4 font-medium text-gray-900 dark:text-white">
                            <div class="flex items-center gap-3">
                                <div class="w-8 h-8 rounded ${t.kategori.tipe == 'PEMASUKAN' ? 'bg-primary/10 text-primary' : 'bg-accent/10 text-accent'} flex items-center justify-center">
                                    <span class="material-icons-round text-sm">
                                        ${t.kategori.tipe == 'PEMASUKAN' ? 'arrow_downward' : 'arrow_upward'}
                                    </span>
                                </div>
                                ${t.keterangan}
                            </div>
                        </td>
                        <td class="py-4 text-gray-600 dark:text-gray-300">
                            ${t.kategori.namaKategori}
                        </td>
                        <td class="py-4 text-right font-medium ${t.kategori.tipe == 'PEMASUKAN' ? 'text-green-600 dark:text-green-400' : 'text-gray-900 dark:text-white'}">
                            ${t.kategori.tipe == 'PEMASUKAN' ? '+' : '-'}Rp <fmt:formatNumber value="${t.jumlah}" pattern="#,##0" />
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty transaksiList}">
                    <tr>
                        <td colspan="4" class="py-8 text-center text-muted-light dark:text-muted-dark">
                            Belum ada transaksi. <a href="${pageContext.request.contextPath}/transaksi" class="text-primary hover:underline">Buat transaksi pertama</a>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
    <div class="flex items-center justify-between mt-6 pt-4 border-t border-gray-100 dark:border-gray-700">
        <p class="text-sm text-gray-500 dark:text-gray-400">
            Menampilkan <span class="font-medium" id="visibleCount">${transaksiList != null ? transaksiList.size() : '0'}</span> transaksi
        </p>
    </div>
</main>
<script>
function filterTable() {
    var input = document.getElementById("searchInput");
    var filter = input.value.toLowerCase();
    var rows = document.querySelectorAll("#transaksiTable tbody tr");
    var visible = 0;
    rows.forEach(function(row) {
        var text = row.textContent.toLowerCase();
        var match = text.indexOf(filter) > -1;
        row.style.display = match ? "" : "none";
        if (match) visible++;
    });
    document.getElementById("visibleCount").textContent = visible;
}
</script>
