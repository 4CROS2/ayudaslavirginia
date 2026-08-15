# Ayudas La Virginia

Aplicación Flutter para coordinar solicitudes y entregas de ayuda humanitaria en La Virginia, Risaralda.

## Ejecutar

```bash
flutter pub get
flutter run
```

## Verificar y compilar

```bash
flutter analyze
flutter test
flutter build appbundle --release
flutter build ipa --release
```

El código nativo está configurado para Android e iOS con el identificador `co.lavirginia.ayudas`. Antes de publicar se deben conectar servicios productivos de autenticación, base de datos, almacenamiento y mapas; establecer las URLs de privacidad y soporte; reemplazar iconos; y configurar las credenciales de firma de las cuentas oficiales.

## Alcance incluido

- Tablero de situación y aviso de emergencia.
- Mapa operativo con ubicaciones públicas aproximadas.
- Listado, búsqueda y filtros por estado.
- Formulario guiado para crear solicitudes.
- Detalle con cantidades solicitadas, comprometidas, entregadas y faltantes.
- Registro demostrativo de compromisos y entregas parciales.
- Historial de actividad y resumen de coordinación.
- Datos ficticios sin información personal real.

## Arquitectura siguiente para producción

La app debe conectarse a una API segura con PostgreSQL. Los permisos y cambios de estado deben validarse en el servidor. Fotografías deben almacenarse fuera de la base de datos y la dirección exacta solo debe entregarse a roles autorizados. El estado actual es un cliente móvil funcional con repositorio local en memoria, adecuado para validación de experiencia, no para operar una emergencia real sin el backend.


## Pw61STc9iCzvFa6A