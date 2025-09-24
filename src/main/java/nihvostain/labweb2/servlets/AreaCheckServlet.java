package nihvostain.labweb2.servlets;

import java.io.*;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import nihvostain.labweb2.Checker;
import nihvostain.labweb2.JSONResponse;
import nihvostain.labweb2.Point;

public class AreaCheckServlet extends HttpServlet {
    private String message;
    private HashMap<String, String> data;
    public void init() {
        message = "Hello World!";
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

        data = Checker.parse(request.getQueryString());
        Checker checker = new Checker(data);
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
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

            Point point = new Point(checker.getX(), checker.getY(), checker.getR(), checker.inZone(), elapsedTime/1000);
            System.out.println(point);
            out.print(point);
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(JSONResponse.BAD.getResponse().formatted(data));
        }
        out.flush();
    }

    public void destroy() {
    }
}