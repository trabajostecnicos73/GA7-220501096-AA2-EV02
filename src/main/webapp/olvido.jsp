<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recuperar Contraseña</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome para iconos -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- CSS personalizado -->
    <link href="css/olvido.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row justify-content-center">
            <div class="col-12 col-sm-10 col-md-8 col-lg-6 col-xl-5">
                <div class="recuperar-container">
                    <!-- Icono de casa -->
                    <i class="fas fa-home home-icon" onclick="window.location.href='index.jsp'" title="Ir al inicio"></i>
                    
                    <!-- Icono principal -->
                    <div class="icono-principal">
                        <i class="fas fa-key"></i>
                    </div>
                    
                    <!-- Título -->
                    <h1 class="recuperar-titulo">¿OLVIDASTE TU CONTRASEÑA?</h1>
                    
                    <!-- Subtítulo explicativo -->
                    <p class="subtitulo">No te preocupes, ingresa tu correo electrónico y te enviaremos las instrucciones para recuperar tu contraseña.</p>
                    
                    <!-- Formulario -->
                    <form action="procesarRecuperacion.jsp" method="post" id="recuperarForm">
                        <!-- Campo de correo -->
                        <div class="form-group">
                            <div class="input-wrapper">
                                <i class="fas fa-envelope input-icon"></i>
                                <input type="email" class="form-control" name="correo" placeholder="Ingresa tu correo electrónico" required>
                            </div>
                        </div>
                        
                        <!-- Campo de cédula como validación adicional -->
                        <div class="form-group">
                            <div class="input-wrapper">
                                <i class="fas fa-id-card input-icon"></i>
                                <input type="text" class="form-control" name="cedula" placeholder="Ingresa tu número de cédula" required>
                            </div>
                        </div>
                        
                        <!-- Botón de enviar -->
                        <button type="submit" class="btn btn-recuperar">
                            <i class="fas fa-paper-plane"></i>
                            ENVIAR INSTRUCCIONES
                        </button>
                    </form>
                    
                    <!-- Enlaces adicionales -->
                    <div class="enlaces-adicionales">
                        <a href="index.html" class="enlace-secundario">
                            <i class="fas fa-arrow-left"></i>
                            Volver al Login
                        </a>
                        <a href="registro.jsp" class="enlace-secundario">
                            <i class="fas fa-user-plus"></i>
                            Crear nueva cuenta
                        </a>
                    </div>
                    
                    <!-- Información de contacto -->
                    <div class="info-contacto">
                        <p class="texto-ayuda">
                            <i class="fas fa-info-circle"></i>
                            ¿Sigues teniendo problemas?
                        </p>
                        <a href="mailto:soporte@tuempresa.com" class="enlace-soporte">
                            <i class="fas fa-headset"></i>
                            Contactar Soporte
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal de confirmación -->
    <div class="modal fade" id="confirmacionModal" tabindex="-1" aria-labelledby="confirmacionModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="confirmacionModalLabel">
                        <i class="fas fa-check-circle me-2"></i>
                        Solicitud Enviada
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body text-center">
                    <div class="mb-3">
                        <i class="fas fa-envelope-open-text text-success" style="font-size: 3rem;"></i>
                    </div>
                    <h6>¡Revisa tu correo electrónico!</h6>
                    <p class="mb-0">Si el correo está registrado en nuestro sistema, recibirás las instrucciones para recuperar tu contraseña en los próximos minutos.</p>
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal" onclick="window.location.href='index.html'">
                        <i class="fas fa-sign-in-alt me-1"></i>
                        Ir al Login
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Validación del formulario
        document.getElementById('recuperarForm').addEventListener('submit', function(e) {
            e.preventDefault(); // Prevenir envío normal
            
            const correo = document.querySelector('input[name="correo"]').value;
            const cedula = document.querySelector('input[name="cedula"]').value;
            
            // Validaciones básicas
            if (!correo || !cedula) {
                mostrarAlerta('Por favor, complete todos los campos.', 'warning');
                return false;
            }
            
            // Validar formato de correo
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(correo)) {
                mostrarAlerta('Por favor, ingrese un correo electrónico válido.', 'danger');
                return false;
            }
            
            // Validar formato de cédula
            if (!/^\d{6,15}$/.test(cedula)) {
                mostrarAlerta('La cédula debe contener entre 6 y 15 dígitos.', 'danger');
                return false;
            }
            
            // Mostrar loading en el botón
            const btn = this.querySelector('button[type="submit"]');
            const textoOriginal = btn.innerHTML;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> ENVIANDO...';
            btn.disabled = true;
            
            // Simular envío (aquí normalmente harías la petición al servidor)
            setTimeout(() => {
                // Restaurar botón
                btn.innerHTML = textoOriginal;
                btn.disabled = false;
                
                // Mostrar modal de confirmación
                const modal = new bootstrap.Modal(document.getElementById('confirmacionModal'));
                modal.show();
                
                // Limpiar formulario
                this.reset();
            }, 2000);
        });
        
        // Función para mostrar alertas
        function mostrarAlerta(mensaje, tipo) {
            // Remover alertas existentes
            const alertasExistentes = document.querySelectorAll('.alert');
            alertasExistentes.forEach(alerta => alerta.remove());
            
            // Crear nueva alerta
            const alerta = document.createElement('div');
            alerta.className = `alert alert-${tipo} alert-dismissible fade show`;
            alerta.innerHTML = `
                ${mensaje}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            `;
            
            // Insertar antes del formulario
            const form = document.getElementById('recuperarForm');
            form.parentNode.insertBefore(alerta, form);
            
            // Auto-remover después de 5 segundos
            setTimeout(() => {
                if (alerta.parentNode) {
                    alerta.remove();
                }
            }, 5000);
        }
        
        // Validación de cédula en tiempo real
        document.querySelector('input[name="cedula"]').addEventListener('input', function(e) {
            this.value = this.value.replace(/[^0-9]/g, '');
            if (this.value.length > 15) {
                this.value = this.value.slice(0, 15);
            }
        });
        
        // Efecto de focus en inputs
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.classList.add('focused');
            });
            
            input.addEventListener('blur', function() {
                if (!this.value) {
                    this.parentElement.classList.remove('focused');
                }
            });
        });
    </script>
</body>
</html>