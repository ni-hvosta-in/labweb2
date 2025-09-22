package nihvostain.labweb2;

import java.io.*;
import java.security.Key;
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
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Area Check</title>");
        out.println("</head>");

        if (checker.isValid()) {


            out.println("""
                <body>
                    <table>
                        <tr>
                             <th>X</th>
                             <th>Y</th>
                             <th>R</th>
                             <th>Is HIT?</th>
                        </tr>
                        <tr>
                            <td>%.2f</td>
                            <td>%.2f</td>
                            <td>%.2f</td>
                            <td>%b</td>
                        </tr>
                    </table>
                    <a href=/labweb2-1.0-SNAPSHOT/>NEW REQUEST</a>
                </body>
                </html>
                """.formatted(checker.getX(), checker.getY(), checker.getR(), checker.inZone()));
        } else {
            out.println("<body>");
            out.println("<h1>Error in Data</h1>");
            out.println("<a href=\"/labweb2-1.0-SNAPSHOT/\">Новый запрос</a>");
            out.println("</body>");
            out.println("</html>");
        }

    }

    public void destroy() {
    }
}