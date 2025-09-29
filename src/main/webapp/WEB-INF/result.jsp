<%@ page import="java.util.ArrayList" %>
<%@ page import="nihvostain.labweb2.utility.Point" %>
<%@ page import="nihvostain.labweb2.utility.FormatHelper" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="ru">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ResultTable</title>
    <style>
      table {
        border: 1px solid cadetblue;
        width: 100%;
        min-width: 300px;
        min-height: 100px;
      }
      body {
        text-align: center;
        padding: 10px;
        color: darkred;
        line-height: 1.4;
        font-size: 13px;
      }
      @media (max-width: 800px) {
        body {
          font-size: 10px;
        }
      }
      th {
        background-color: rgba(252, 225, 225, 0.8);
        font-weight: bold;
        border: 1px solid #333;
        padding: 12px;
        text-align: center;
      }

      td {
        background-color: rgba(255, 255, 255, 0.7);
        border: 1px solid #333;
        padding: 12px;
        text-align: center;
      }
      a {
        font-size: 30px;
      }
    </style>
  </head>
  <body>
    <table>
      <tr>
        <th>X</th>
        <th>Y</th>
        <th>R</th>
        <th>Is there a hit?</th>
        <th>Current time</th>
        <th>Work time</th>
      </tr>
      <tbody>
        <%
          ArrayList<Point> points = (ArrayList<Point>) application.getAttribute("points");

          if (points == null) {

        %>
        <tr>
          <td colspan="6"> Нет результатов</td>
        </tr>
        <%
          } else {
            Point p = points.get(points.size()-1);
            String isHit;
            if (p.isHit()){
              isHit = "YES";
            } else {
              isHit = "NO";
            }
        %>
        <tr>
          <td><%=FormatHelper.formatDouble(p.getX())%></td>
          <td><%=FormatHelper.formatDouble(p.getY())%></td>
          <td><%=FormatHelper.formatDouble(p.getR())%></td>
          <td><%=isHit%></td>
          <td><%=p.getNow()%></td>
          <td><%=p.getElapsedTime() + " ms"%></td>
        </tr>
      <%
        }
      %>
      </tbody>
    </table>
  <a href="labweb2-1.0-SNAPSHOT/">Home page</a>
  </body>
</html>
