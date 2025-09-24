package nihvostain.labweb2;

import java.io.*;
import java.security.Key;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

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

            out.print(JSONResponse.GOOD.getResponse().formatted(checker.inZone(),
                    ZonedDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")), elapsedTime/1000));
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(JSONResponse.BAD.getResponse().formatted(data));
        }
        out.flush();
    }

    public void destroy() {
    }
}