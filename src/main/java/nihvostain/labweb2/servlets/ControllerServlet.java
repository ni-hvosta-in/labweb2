package nihvostain.labweb2.servlets;

import java.io.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Set;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import nihvostain.labweb2.utility.Checker;
import nihvostain.labweb2.utility.Point;

public class ControllerServlet extends HttpServlet {
    private String message;
    private final Set<String> mandatoryKeys = Set.of("r", "x", "y");
    public void init() {
        message = "Hello World!";
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

        System.out.println("=== Request Data ===");
        System.out.println("Method : " + request.getMethod());
        System.out.println("URL: " + request.getRequestURL());
        System.out.println("Query String: " + request.getQueryString());

        long startTime = System.nanoTime();
        ServletContext context = getServletContext();
        ArrayList<Point> points = (ArrayList<Point>) context.getAttribute("points");

        if (points == null) {
            points = new ArrayList<>();
            context.setAttribute("points", points);
        }

        if (request.getQueryString() != null) {
            HashMap<String, String> data = Checker.parse(request.getQueryString());
            if (data.keySet().containsAll(mandatoryKeys)) {
                request.setAttribute("startTime", startTime);
                request.setAttribute("forward", true);
                RequestDispatcher rd = request.getRequestDispatcher("/areaCheck");
                rd.forward(request, response);
            } else {
               String action =  data.get("action");
               if (action != null && action.equals("clear")) {
                   points.clear();
                   response.setStatus(HttpServletResponse.SC_OK);
               } else {
                   RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/index.jsp");
                   rd.forward(request, response);
               }
            }
        } else {
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/index.jsp");
            rd.forward(request, response);
        }

    }


    public void destroy() {
    }
}