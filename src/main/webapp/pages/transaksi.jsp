<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Kategori" %>
<main class="flex-grow sk-card rounded-xl p-6">
    <div class="p-6 sm:p-8">
        <div class="flex items-center justify-between mb-6">
            <h2 class="text-xl font-bold text-gray-900 dark:text-white flex items-center gap-2">
                <span class="material-icons-round text-primary">receipt_long</span>
                Transaksi Baru
            </h2>
        </div>

        <% if ("error".equals(request.getParameter("status"))) { %>
            <div class="mb-4 p-3 rounded-lg bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 text-sm text-red-700 dark:text-red-300 flex items-center gap-2">
                <span class="material-icons-round text-base">error_outline</span>
                Gagal menyimpan transaksi. Silakan coba lagi.
            </div>
        <% } %>

        <form class="space-y-6" method="post" action="${pageContext.request.contextPath}/transaksi">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="col-span-1">
                    <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2" for="tanggal">Tanggal</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <span class="material-icons-round text-gray-400 text-lg">calendar_today</span>
                        </div>
                        <input class="block w-full sk-input rounded-xl pl-10 sm:text-sm dark:text-white" id="tanggal" name="tanggal" type="date" required />
                    </div>
                </div>
                <div class="col-span-1">
                    <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2" for="jumlah">Jumlah (Rp)</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <span class="text-gray-400 sm:text-lg">Rp</span>
                        </div>
                        <input class="block w-full sk-input rounded-xl pl-10 pr-4 pt-3 pb-3 sm:text-lg dark:text-white placeholder-gray-400" id="jumlah" name="jumlah" placeholder="0.00" type="number" step="0.01" required />
                    </div>
                </div>
                <div class="col-span-1">
                    <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2" for="kategori_id">Kategori</label>
                    <select class="block w-full sk-input rounded-xl sm:text-sm dark:text-white" id="kategori_id" name="kategori_id" required>
                        <option value="">-- Pilih Kategori --</option>
                        <%
                            List<Kategori> kategoriList = (List<Kategori>) request.getAttribute("kategoriList");
                            if (kategoriList != null) {
                                for (Kategori k : kategoriList) {
                        %>
                        <option value="<%= k.getIdKategori() %>"><%= k.getNamaKategori() %> (<%= k.getTipe().equals("PEMASUKAN") ? "Pemasukan" : "Pengeluaran" %>)</option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>
                <div class="col-span-1">
                    <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2" for="keterangan">Keterangan</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <span class="material-icons-round text-gray-400 text-lg">description</span>
                        </div>
                        <input class="block w-full sk-input rounded-xl pl-10 sm:text-sm dark:text-white" id="keterangan" name="keterangan" placeholder="Mis: Belanja bulanan" type="text" />
                    </div>
                </div>
            </div>
            <div class="flex items-center justify-end gap-3 pt-4 border-t border-gray-100 dark:border-gray-700">
                <a href="${pageContext.request.contextPath}/dashboard" class="px-5 py-2.5 text-sm font-medium sk-btn-secondary rounded-xl">
                    Batal
                </a>
                <button class="px-5 py-2.5 text-sm font-medium text-white sk-btn rounded-xl flex items-center gap-2" type="submit">
                    <span class="material-icons-round text-base">save</span> Simpan Transaksi
                </button>
            </div>
        </form>
    </div>
</main>
