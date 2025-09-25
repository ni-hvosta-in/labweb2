package nihvostain.labweb2.servlets;

import java.io.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Set;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import nihvostain.labweb2.Checker;
import nihvostain.labweb2.Point;

public class ControllerServlet extends HttpServlet {
    private String message;
    private final Set<String> keys = Set.of("r", "x", "y");
    public void init() {
        message = "Hello World!";
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

        System.out.println("=== Request Data ===");
        System.out.println("Method : " + request.getMethod());
        System.out.println("URL: " + request.getRequestURL());
        System.out.println("Query String: " + request.getQueryString());
        long startTime = System.nanoTime();

        if (request.getQueryString() != null) {
            HashMap<String, String> data = Checker.parse(request.getQueryString());
            if (data.keySet().equals(keys)) {
                request.setAttribute("startTime", startTime);
                RequestDispatcher rd = request.getRequestDispatcher("/areaCheck");
                rd.forward(request, response);
            }
        } else {
            ServletContext context = getServletContext();
            ArrayList<Point> points = (ArrayList<Point>) context.getAttribute("points");
            if (points == null) {
                points = new ArrayList<>();
                context.setAttribute("points", points);
            }
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/index.jsp");
            rd.forward(request, response);
        }

    }


    public void destroy() {
    }
}