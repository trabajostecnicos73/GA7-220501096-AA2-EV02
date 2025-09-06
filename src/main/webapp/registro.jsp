<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Usuario</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome para iconos -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- CSS personalizado -->
    <link href="css/registro.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row justify-content-center">
            <div class="col-12 col-sm-8 col-md-6 col-lg-4">
                <div class="registro-container">
                    <!-- Icono de casa -->
                    <i class="fas fa-arrow-left atras-icon" onclick="window.location.href='index.html'"></i>
                    
                    <!-- Título -->
                    <h1 class="registro-titulo">REGISTRO</h1>
                    
                    <!-- Formulario -->
                    <form action="procesarRegistro.jsp" method="post" id="registroForm">
                        <div class="form-group">
                            <input type="text" class="form-control" name="nombre" placeholder="Nombre" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="text" class="form-control" name="apellido" placeholder="Apellido" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="text" class="form-control" name="cedula" placeholder="No. Cedula" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="tel" class="form-control" name="telefono" placeholder="Telefono" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="email" class="form-control" name="correo" placeholder="Correo Electronico" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="password" class="form-control" name="contrasena" placeholder="Contraseña" required>
                        </div>
                        
                        <div class="form-group">
                            <input type="password" class="form-control" name="confirmarContrasena" placeholder="Confirmar Contraseña" required>
                        </div>
                        
                        <!-- Términos y condiciones -->
                        <div class="terminos-container">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="terminos" name="terminos" required>
                                <label class="form-check-label" for="terminos">
                                    Acepto
                                </label>
                            </div>
                            <a href="#" class="terminos-link" data-bs-toggle="modal" data-bs-target="#terminosModal">
                                Términos y Condiciones
                            </a>
                        </div>
                        
                        <!-- Botón de registro -->
                        <button type="submit" class="btn btn-registrar">
                            REGISTRARME
                        </button>
                    </form>
                    
                    <!-- Ya tengo cuenta -->
                    <div class="ya-cuenta">
                        <a href="index.html">Ya tengo una cuenta</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal para Términos y Condiciones -->
    <div class="modal fade" id="terminosModal" tabindex="-1" aria-labelledby="terminosModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="terminosModalLabel">Términos y Condiciones</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <h6>1. Aceptación de los términos</h6>
                    <p>Al registrarse en nuestra plataforma, usted acepta cumplir con estos términos y condiciones.</p>
                    
                    <h6>2. Uso de la información</h6>
                    <p>La información proporcionada será utilizada únicamente para los fines del servicio y no será compartida con terceros sin su consentimiento.</p>
                    
                    <h6>3. Responsabilidades del usuario</h6>
                    <p>El usuario se compromete a proporcionar información veraz y mantener la confidencialidad de sus credenciales de acceso.</p>
                    
                    <h6>4. Privacidad</h6>
                    <p>Respetamos su privacidad y protegemos sus datos personales según las leyes aplicables de protección de datos.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal" onclick="aceptarTerminos()">Aceptar</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Función para aceptar términos
        function aceptarTerminos() {
            document.getElementById('terminos').checked = true;
        }
        
        // Validación del formulario
        document.getElementById('registroForm').addEventListener('submit', function(e) {
            const contrasena = document.querySelector('input[name="contrasena"]').value;
            const confirmarContrasena = document.querySelector('input[name="confirmarContrasena"]').value;
            
            if (contrasena !== confirmarContrasena) {
                e.preventDefault();
                alert('Las contraseñas no coinciden. Por favor, verifique.');
                return false;
            }
            
            if (!document.getElementById('terminos').checked) {
                e.preventDefault();
                alert('Debe aceptar los términos y condiciones para continuar.');
                return false;
            }
        });
        
        // Validación de cédula (solo números)
        document.querySelector('input[name="cedula"]').addEventListener('input', function(e) {
            this.value = this.value.replace(/[^0-9]/g, '');
        });
        
        // Validación de teléfono (solo números)
        document.querySelector('input[name="telefono"]').addEventListener('input', function(e) {
            this.value = this.value.replace(/[^0-9+\-\s]/g, '');
        });
    </script>
</body>
</html>