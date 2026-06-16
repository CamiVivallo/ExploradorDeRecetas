<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

    <%@ taglib prefix="c" uri="jakarta.tags.core" %>


        <!DOCTYPE html>
        <html lang="es">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">

            <title>Explorador de recetas</title>

            <link rel="stylesheet" href="<c:url value='/css/style.css' />">
        </head>

        <body>

            <main class="contenedor">

                <h1>Explorador de recetas</h1>

                <p>Selecciona una receta para conocer sus ingredientes:</p>

                <ul class="lista-recetas">

                    <c:forEach var="receta" items="${listaRecetas}">

                        <c:url var="detalleReceta" value="/recetas/${receta}" />

                        <li>
                            <a href="${detalleReceta}">
                                <c:out value="${receta}" />
                            </a>
                        </li>

                    </c:forEach>

                </ul>

            </main>

        </body>

        </html>