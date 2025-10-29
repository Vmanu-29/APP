# Parqueadero - Taller JWT (módulo)

Este paquete contiene los archivos **lib/** y **pubspec.yaml** para crear un proyecto Flutter ejecutable que implementa:

- Login contra API (https://parking.visiontic.com.co/api/login)
- Manejo de estados (cargando/éxito/error) con Provider
- Almacenamiento local: shared_preferences (no sensible) y flutter_secure_storage (sensible)
- Pantalla de evidencia para mostrar lo almacenado
- Botón de cerrar sesión que borra datos

## Cómo usar
1. Instala Flutter y verifica `flutter doctor`.
2. Crea un nuevo proyecto Flutter vacío:
   ```bash
   flutter create .
