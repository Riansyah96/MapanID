package controller;

import dao.KategoriDAO;
import dao.TransaksiDAO;
import dao.AnggaranDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import model.Transaksi;
import model.User;

@WebServlet("/dashboard")
public class DashboardController extends BaseController {

    private final TransaksiDAO transaksiDAO = new TransaksiDAO();
    private final AnggaranDAO anggaranDAO = new AnggaranDAO();
    private final KategoriDAO kategoriDAO = new KategoriDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User user = (User) req.getSession(false).getAttribute("user");

        if (user != null) {
            int userId = user.getIdUser();
            req.setAttribute("totalTransaksi",
                    transaksiDAO.countByUserId(userId));
            req.setAttribute("totalAnggaran",
                    anggaranDAO.countByUserId(userId));
            req.setAttribute("totalKategori",
                    kategoriDAO.countByUserId(userId));

            BigDecimal pemasukan = transaksiDAO.sumByTypeAndUserId("PEMASUKAN", userId);
            BigDecimal pengeluaran = transaksiDAO.sumByTypeAndUserId("PENGELUARAN", userId);
            req.setAttribute("totalPemasukan", pemasukan);
            req.setAttribute("totalPengeluaran", pengeluaran);
            req.setAttribute("saldo", pemasukan.subtract(pengeluaran));

            List<Transaksi> recent = transaksiDAO.findByUserId(userId);
            if (recent.size() > 5) {
                recent = recent.subList(0, 5);
            }
            req.setAttribute("recentTransaksiList", recent);
        }

        req.setAttribute("activePage", "dashboard");
        render(req, resp, "/pages/dashboard.jsp");
    }
}
