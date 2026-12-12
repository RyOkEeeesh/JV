package jp.ac.hal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jp.ac.hal.model.Health;
import jp.ac.hal.model.HealthCheckLogic;

import java.io.IOException;

@WebServlet("/HealthCheck")
public class HealthCheck extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.sendRedirect(req.getContextPath() + "/");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        double height = parseDoubleOrZero(req.getParameter("height"));
        double weight = parseDoubleOrZero(req.getParameter("weight"));

        Health health = new Health(height, weight);
        HealthCheckLogic logic = new HealthCheckLogic();
        logic.execute(health);

        req.setAttribute("health", health);
        req.getRequestDispatcher("/WEB-INF/jsp/healthCheckResult.jsp").forward(req, res);
    }

    private double parseDoubleOrZero(String value) {
        if (value == null || value.isBlank()) {
            return 0.0;
        }
        try {
            return Double.parseDouble(value);
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }
}
