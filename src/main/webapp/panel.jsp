<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SmartParking - Panel</title>
        <link href="css/panel.css" rel="stylesheet" type="text/css"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>
    <body class="container">
        <%
            if (session.getAttribute("username") == null) {
                response.sendRedirect("index.html");
                return;
            }
        %>
        
        <!-- Header con configuración -->
        <header class="header">
            <div class="header-content">
                <form action="index.html" method="post" class="back-form">
                    <button type="submit" class="back-btn">
                        <i class="fas fa-arrow-left"></i>
                    </button>
                </form>
                <h1 class="app-title">SmartParking</h1>
                <form action="configuracion.jsp" method="post" class="config-form">
                    <button type="submit" class="config-btn">
                        <i class="fas fa-cog"></i>
                    </button>
                </form>
            </div>
        </header>

        <!-- Contenedor del mapa -->
        <section class="mapa-container">
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3976.682778222845!2d-74.05888072582494!3d4.663870342334097!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8e3f9c9a6f3f3e2f%3A0x9f3c7b6f3e2f3e2f!2sBogot%C3%A1%2C%20Colombia!5e0!3m2!1ses!2sco!4v1694030400000!5m2!1ses!2sco" 
                allowfullscreen 
                loading="lazy" 
                referrerpolicy="no-referrer-when-downgrade"
                title="Mapa de ubicación">
            </iframe>
            
            <!-- Pin de ubicación con nombre -->
            <div class="location-pin">
                <i class="fas fa-map-marker-alt"></i>
                <span class="location-name">SmartParking</span>
            </div>
        </section>

        <!-- Sección de disponibilidad -->
        <section class="disponibilidad-section">
            <div class="disponibilidad-header">
                <h2>CUPOS DISPONIBLES</h2>
            </div>
            <div class="disponibilidad-content">
                <div class="vehicle-info">
                    <div class="vehicle-item">
                        <i class="fas fa-motorcycle vehicle-icon"></i>
                        <span class="vehicle-count">40</span>
                    </div>
                    <div class="vehicle-item">
                        <i class="fas fa-car vehicle-icon"></i>
                        <i class="fas fa-truck vehicle-icon"></i>
                        <span class="vehicle-count">72</span>
                    </div>
                </div>
            </div>
        </section>

        <!-- Botón Como Llegar -->
        <section class="navigation-section">
            <button class="btn-como-llegar">COMO LLEGAR</button>
        </section>

        <!-- Sección de acciones principales -->
        <section class="acciones-principales">
            <form action="reserva.jsp" method="post" class="action-form">
                <button type="submit" class="action-btn reserva-btn">
                    <i class="fas fa-calendar-check"></i>
                    <span>Reserva</span>
                </button>
            </form>
            
            <form action="pago.jsp" method="post" class="action-form">
                <button type="submit" class="action-btn pago-btn">
                    <i class="fas fa-dollar-sign"></i>
                    <span>Pago</span>
                </button>
            </form>
            
            <form action="notificacion.jsp" method="post" class="action-form">
                <button type="submit" class="action-btn notificacion-btn">
                    <i class="fas fa-bell"></i>
                    <span>Notificación</span>
                </button>
            </form>
        </section>
    </body>
</html>
