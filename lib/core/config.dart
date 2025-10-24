class AppConfig {
  // Cambia según el dispositivo
  // Emulador Android
  //static const String baseUrl = 'http://10.0.2.2:8000';

  // Dispositivo físico (reemplazar por IP de tu PC)
  // static const String baseUrl = 'http://192.168.1.100:8000';

  // Web / Desktop (requiere CORS en FastAPI)
  static const String baseUrl = 'http://localhost:8000';
}
