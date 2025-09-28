package nihvostain.labweb2.servlets;

import java.io.*;
import java.util.ArrayList;
import java.util.HashMap;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import nihvostain.labweb2.utility.Checker;
import nihvostain.labweb2.utility.JSONResponse;
import nihvostain.labweb2.utility.Point;

public class AreaCheckServlet extends HttpServlet {
    private String message;
    private HashMap<String, String> data;
    public void init() {
        message = "Hello World!";
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

        String referer = request.getHeader("Referer");
        if (referer == null) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Напрямую нельзя");
        } else {
            data = Checker.parse(request.getQueryString());
            Checker checker = new Checker(data);
            response.setContentType("application/json");
            PrintWriter out = response.getWriter();

            ServletContext context = getServletContext();

            if (checker.isValid()) {
                response.setStatus(HttpServletResponse.SC_OK);

                long elapsedTime;
                Object attr = request.getAttribute("startTime");
                if (attr instanceof Long) {
                    long start = (Long) attr;
                    elapsedTime = System.nanoTime() - start;
                } else {
                    elapsedTime = -1;
                }

                ArrayList<Point> points = (ArrayList<Point>) context.getAttribute("points");
                if (points == null) {
                    points = new ArrayList<>();
                    context.setAttribute("points", points);
                }
                Point point = new Point(checker.getX(), checker.getY(), checker.getR(), checker.inZone(), elapsedTime / 1000);
                points.add(point);
                System.out.println(points);
                out.print(point);
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print(JSONResponse.BAD.getResponse().formatted(data));
            }
            out.flush();
        }
    }

    public void destroy() {
    }
}