<%@ page import="java.util.ArrayList" %>
<%@ page import="nihvostain.labweb2.utility.Point" %>
<%@ page import="nihvostain.labweb2.utility.FormatHelper" %>
<%@ page import="java.util.Collections" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>lab2web</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css">

    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>
    <style>
        body, button     {
            text-align: center;
            padding: 10px;
            border: 2px groove coral;
            color: blue;
            line-height: 1.4;
            font-size: 13px;
            border-radius: 15px;
        }
        @media (max-width: 800px) {
            body, button {
                font-size: 10px;
            }
        }
        header {
            font-family: serif;
            color: darkred;
            font-size: larger;
        }

        header a {
            color: inherit;
            text-decoration: none;
        }

        header > p {
            margin: 3px;
        }

        .fio::before{
            content: "ℹ️";
        }

        table {
            border: 1px solid cadetblue;
            width: 100%;
            min-width: 300px;
            min-height: 100px;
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

        button:hover{
            background-color: bisque;
            transform: scale(110%);
            font-style: italic;
            transition: all 0.5s ease;
        }

        input, select, button {
            padding: 1%;
            margin: 1%;
        }

        button {
            width: 40%;
            height: 5%;
        }

        .x-buttons {
            display: flex;
            justify-content: center;
            gap: 8px;
            flex-wrap: wrap;         /* перенос на новую строку, если не влезают */
            margin-top: 5px;
        }

        .x-buttons .x-button {
            box-sizing: border-box;
            width: 50px;
            padding: 0;
            margin: 0;
            text-align: center;
            line-height: 30px;
            border: 2px groove coral;
            border-radius: 15px;
            color: blue;
            background: white;
            cursor: pointer;
            transition: all 0.5s ease;
        }

        .x-buttons .x-button:hover {
            background-color: bisque;
            transform: scale(1.1);
            font-style: italic;
        }

        .x-button.selected {
            background-color: #fbaeae;
            border-color: rgb(65, 1, 255);
        }

        .error {
            border: 2px solid red;
            background-color: #ffe6e6;
        }

        input[type="radio"].error {
            outline: 2px solid red;
            box-shadow: 0 0 5px red;
        }

        input[type="radio"].error + label {
            color: red;
        }
        .form-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 20px;
        }

        canvas
        {
            border: 1px solid black;
            background-color: #ff9494;
            width: 200px;
            height: 200px;
        }
    </style>
</head>
<body>
<header>
    <p>Лабораторная работа №2<p>
    <p class="fio">
        <a href="https://my.itmo.ru/persons/466207?p=1&q=%D0%BA%D0%BE%D0%B2%D1%8B%D1%80%D1%88%D0%B8%D0%BD">Ковыршин Александр Сергеевич </a>
    </p>
    <p>P3217</p>
    <p>Вариант 466207</p>
</header>

<div class = "form-container">
    <table>

        <tr>
            <td colspan="3" style="width: 50%; vertical-align: top;">
                <svg id="graph" width="200" height="200" style="border:1px solid black; background-color:#f0f8ff;"></svg>
            </td>
            <td colspan="3" style="width: 50%; vertical-align: top;">
                <form method="get"  id="mainForm">

                    <div>
                        <input type="hidden" name="x" id="hiddenX">
                        <label>Выберите X:</label>
                        <div class="x-buttons">
                            <button type="button" class="x-button" data-value="-2">-2</button>
                            <button type="button" class="x-button" data-value="-1.5">-1.5</button>
                            <button type="button" class="x-button" data-value="-1">-1</button>
                            <button type="button" class="x-button" data-value="-0.5">-0.5</button>
                            <button type="button" class="x-button" data-value="0">0</button>
                            <button type="button" class="x-button" data-value="0.5">0.5</button>
                            <button type="button" class="x-button" data-value="1">1</button>
                            <button type="button" class="x-button" data-value="1.5">1.5</button>
                            <button type="button" class="x-button" data-value="2">2</button>
                        </div>
                    </div>

                    <div>
                        <label for = "inputY">Введите Y:</label>
                        <input type="text" name="y" placeholder="{-3..3}" id="inputY">
                    </div>

                    <div>
                        <label for = "inputR">Введите R:</label>
                        <input type="text" name="r" placeholder="{1..4}" id="inputR">
                    </div>

                    <div>
                        <button type="submit" id = 'submitButton'>Проверить попадание</button>
                    </div>

                    <div>
                        <button type="button" id = 'clearButton'>Очистить таблицы</button>
                    </div>
                </form>
            </td>
        </tr>

        <tr>
            <th>X</th>
            <th>Y</th>
            <th>R</th>
            <th>Попал?</th>
            <th>Текущее время</th>
            <th>Время работы</th>
        </tr>
        <tbody id="resultsBody">
            <%
                ArrayList<Point> points =  (ArrayList<Point>) application.getAttribute("points");
            %>
            <script>
                const initialPoints = [];
            </script>
            <%
                for (int i = points.size()-1; i >= 0; i--){
                    Point p = points.get(i);
                    String isHit = "";
                    if (p.isHit()){
                        isHit = "Попал✅";
                    } else {
                        isHit = "Промазал❌";
                    }
            %>
            <tr>
                <td><%=FormatHelper.formatDouble(p.getX())%></td>
                <td><%=FormatHelper.formatDouble(p.getY())%></td>
                <td><%=FormatHelper.formatDouble(p.getR())%></td>
                <td><%=isHit%></td>
                <td><%=p.getNow()%></td>
                <td><%=p.getElapsedTime() + " μs"%></td>
            </tr>

            <script>
                initialPoints.push({
                    x: <%=p.getX()%>,
                    y: <%=p.getY()%>,
                    r: <%=p.getR()%>
                });
            </script>
            <% }%>

        </tbody>

    </table>
</div>
<script>
    toastr.options = {
        "closeButton": true,
        "progressBar": true,
        "positionClass": "toast-top-right",
        "timeOut": "2000"
    };

    const xButtons = document.querySelector('.x-buttons');
    const yInput = document.getElementById('inputY');
    const rInput = document.getElementById('inputR');
    const submitButton = document.getElementById('submitButton');
    const form = document.getElementById('mainForm');
    const clearButton = document.getElementById('clearButton');
    const xHidden = document.getElementById('hiddenX');
    const svg = document.getElementById('graph');
    const resultsBody = document.getElementById('resultsBody');
    const scale = 40; // расстояние между метками = 40px
    const points = [];

    function checkX() {
        const selectedButton = xButtons.querySelector('.x-button.selected');
        if (!selectedButton) {
            xButtons.classList.add('error');
            return false;
        } else {
            xButtons.classList.remove('error');
            return true;
        }
    }

    function checkY() {
        const value = yInput.value;
        const isValid = /^-?\d+(\.\d+)?$/.test(value) && parseFloat(value) >= -3 && parseFloat(value) <= 3;

        if (!isValid) {
            yInput.classList.add('error');
            return false;
        } else {
            yInput.classList.remove('error');
            return true;
        }
    }

    function checkR (){

        const value = rInput.value;
        const isValid = /^-?\d+(\.\d+)?$/.test(value) && parseFloat(value) >= 1 && parseFloat(value) <= 4;

        if (!isValid) {
            rInput.classList.add('error');
            return false;
        } else {
            rInput.classList.remove('error');
            return true;
        }

    }



    document.addEventListener('DOMContentLoaded', function() {
        console.log("нарисовал график при загрузке");
        drawGraph();
        initialPoints.forEach(point => {
           drawPoint(point.x, point.y, point.r);
        });
    });


    yInput.addEventListener('input', function() {

        this.value = this.value.replace(/[^0-9.-]/g, '');
        this.value = this.value.replace(/\.\./g, '.');
        this.value = this.value.replace(/--/g, '-');
        if (this.value.indexOf('-') > 0) {
            this.value = this.value.replace(/-/g, '');
        }

        checkY();

    });

    rInput.addEventListener('input', function() {

        this.value = this.value.replace(/[^0-9.-]/g, '');
        this.value = this.value.replace(/\.\./g, '.');
        this.value = this.value.replace(/--/g, '-');
        if (this.value.indexOf('-') > 0) {
            this.value = this.value.replace(/-/g, '');
        }

        checkR();

    });

    xButtons.addEventListener('click', function(event) {
        event.target.classList.add('selected');
        xHidden.value = event.target.dataset.value;
        xButtons.querySelectorAll('.x-button').forEach(btn => {
            if (btn !== event.target) {
                btn.classList.remove('selected');
            }
        });
    });

    function addToTable (x, y, r, isHit, now, elapsedTime){
        let newRow;
        if (isHit){
            newRow = `
                                <tr>
                                    <td>\${x}</td>
                                    <td>\${y}</td>
                                    <td>\${r}</td>
                                    <td>Попал✅</td>
                                    <td>\${now}</td>
                                    <td>\${elapsedTime} μs</td>
                                </tr>
                            `;
        } else {
            newRow = `
                                <tr>
                                    <td>\${x}</td>
                                    <td>\${y}</td>
                                    <td>\${r}</td>
                                    <td>Промазал❌</td>
                                    <td>\${now}</td>
                                    <td>\${elapsedTime} μs</td>
                                </tr>
                            `;
        }

        resultsBody.innerHTML = newRow + resultsBody.innerHTML;
    }
    form.addEventListener('submit', function (event) {
        event.preventDefault();
        const formData = new FormData(form);
        console.log("Форма отправляется");
        if (checkY() && checkR() && checkX()) {

            $.ajax({
                url: window.location.href,
                type: 'GET',
                data: $(this).serialize(),
                success: function(response) {

                    toastr.success('Данные успешно отправлены!');

                    console.log("Успешный ответ:", response);


                    let data = response;
                    const x = formData.get('x');
                    const y = formData.get('y');
                    const r = formData.get('r');
                    const isHit = data.hit;
                    const now = data.now;
                    const elapsedTime = data.elapsedTime;

                    addToTable(x, y, r, isHit, now, elapsedTime);
                    drawPoint(parseFloat(x), parseFloat(y), parseFloat(r));


                    console.log("сохранил таблицу");
                },
                error: function(xhr, status, error) {
                    console.log("Ошибка:", error);
                    toastr.error('Ошибка при отправке данных.');
                }
            });
        } else {
            console.log("BAD - валидация не пройдена");
            toastr.warning('Пожалуйста, исправьте ошибки в форме.');
        }
    });


    clearButton.addEventListener('click', function (event) {
        const resultsBody = document.getElementById("resultsBody");
        if (confirm("Вы уверены, что хотите очистить таблицу?")){
            $.ajax({
               url: window.location.href,
               method: 'GET',
               data: {action: 'clear'},
               success: function (response) {
                   resultsBody.innerHTML = '';
                   drawGraph();
                   console.log("очистил");
               },
               error: function(xhr, status, error) {
                   console.log("Ошибка:", error);
                   toastr.error('Невозможно очистить таблицу');
               }
            });
        }
    });

    svg.addEventListener('click', function (event){
       const centerX = svg.clientWidth/2;
       const centerY = svg.clientHeight/2;
       let x = event.clientX - svg.getBoundingClientRect().x - centerX;
       let y = centerY - (event.clientY - svg.getBoundingClientRect().y);
       const r = parseFloat(rInput.value);
       if (!isNaN(r)) {
           console.log(x * r / (2 * scale), y * r / (2 * scale), r);
           x = Math.round((x * r / (2 * scale)) * 100) / 100;
           y = Math.round((y * r / (2 * scale)) * 100) / 100;
            $.ajax({
                url: window.location.href,
                type: 'GET',
                data: {x, y, r},
                success: function(response) {

                    toastr.success('Данные успешно отправлены!');

                    console.log("Успешный ответ:", response);


                    let data = response;
                    const x = data.x;
                    const y = data.y;
                    const r = data.r;
                    const isHit = data.hit;
                    const now = data.now;
                    const elapsedTime = data.elapsedTime;

                    addToTable(x, y, r, isHit, now, elapsedTime);
                    drawPoint(parseFloat(x), parseFloat(y), parseFloat(r));


                    console.log("сохранил таблицу");
                },
                error: function(xhr, status, error) {
                    console.log("Ошибка:", error);
                    toastr.error('Ошибка при отправке данных.');
                }
            })
       } else {
           toastr.error('Невозможно определить координаты точки, так как не введен R')
       }
    });

    function drawGraph() {
        svg.innerHTML = '';

        const centerX = svg.clientWidth/2;
        const centerY = svg.clientHeight/2;
        function createLine(x1,y1,x2,y2,stroke="black") {
            const line = document.createElementNS("http://www.w3.org/2000/svg","line");
            line.setAttribute("x1",x1); line.setAttribute("y1",y1);
            line.setAttribute("x2",x2); line.setAttribute("y2",y2);
            line.setAttribute("stroke",stroke);
            svg.appendChild(line);
        }

        function createText(x,y,text) {
            const t = document.createElementNS("http://www.w3.org/2000/svg","text");
            t.setAttribute("x",x); t.setAttribute("y",y);
            t.setAttribute("font-size","10px");
            t.textContent = text;
            svg.appendChild(t);
        }

        createLine(0, centerY, 200, centerY);  // X
        createLine(centerX, 0, centerX, 200);  // Y

        ["-R","-R/2","0","R/2","R"].forEach((label,i)=>{
            const x = centerX + (i-2)*scale;
            createLine(x, centerY-4, x, centerY+4);
            createText(x-8, centerY+15, label);
        });

        ["R","R/2","0","-R/2","-R"].forEach((label,i)=>{
            const y = centerY - (i-2)*scale;
            createLine(centerX-4, y, centerX+4, y);
            createText(centerX+8, y+4, label);
        });

        const rect = document.createElementNS("http://www.w3.org/2000/svg","rect");
        rect.setAttribute("x", centerX-40);
        rect.setAttribute("y", centerY-80);
        rect.setAttribute("width", 40);
        rect.setAttribute("height", 80);
        rect.setAttribute("fill","rgba(0,150,255,0.6)");
        rect.setAttribute("stroke","blue");
        svg.appendChild(rect);

        const tri = document.createElementNS("http://www.w3.org/2000/svg","polygon");
        tri.setAttribute("points",
            `\${centerX},\${centerY} \${centerX+40},\${centerY} \${centerX},\${centerY-80}`
        );
        tri.setAttribute("fill","rgba(0,150,255,0.6)");
        tri.setAttribute("stroke","blue");
        svg.appendChild(tri);

        const arc = document.createElementNS("http://www.w3.org/2000/svg","path");
        arc.setAttribute("d", `M \${centerX},\${centerY+40} A 40 40 0 0 0 \${centerX + 40},\${centerY} L \${centerX},\${centerY} Z`);
        arc.setAttribute("fill","rgba(0,150,255,0.6)");
        arc.setAttribute("stroke","blue");
        svg.appendChild(arc);

    }

    function drawPoint(pointX, pointY, R){

        const centerX = svg.clientWidth/2;
        const centerY = svg.clientHeight/2;
        const point = document.createElementNS("http://www.w3.org/2000/svg","circle");

        point.setAttribute("cx", 2* pointX * scale/R  + centerX);
        point.setAttribute("cy", - 2* pointY * scale/R + centerY);
        point.setAttribute("r", 3);
        point.setAttribute("fill", "red");
        svg.append(point)


    }
</script>
</body>
</html>

