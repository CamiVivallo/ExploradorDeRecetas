<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>Detalle de la receta</title>

    <link rel="stylesheet"
        href="<c:url value='/css/style.css' />">
</head>

<body>

    <main class="contenedor">

        <c:choose>

            <c:when test="${not empty mensajeError}">

                <h1>Receta no encontrada</h1>

                <p class="mensaje-error">
                    <c:out value="${mensajeError}" />
                </p>

            </c:when>

            <c:otherwise>

                <h1>
                    <c:out value="${nombreReceta}" />
                </h1>

                <h2>Ingredientes</h2>

                <ul class="lista-ingredientes">

                    <c:forEach
                        var="ingrediente"
                        items="${ingredientes}">

                        <li>
                            <c:out value="${ingrediente}" />
                        </li>

                    </c:forEach>

                </ul>

            </c:otherwise>

        </c:choose>

        <c:url var="volverRecetas" value="/recetas" />

        <a class="boton-volver" href="${volverRecetas}">
            Volver a las recetas
        </a>

    </main>

</body>

</html>