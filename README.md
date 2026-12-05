# BookingRD: instalador para Windows

Esta rama contiene solo el instalador de la versión final. El código fuente está en la rama `version-final-presentacion`.

## Descargar e instalar

1. Arriba en esta página pulsa **Code > Download ZIP** (o comparte el enlace de esta rama).
2. Descomprime el zip (clic derecho > **Extraer todo**). No lo abras dentro del zip.
3. Entra a **BookingRD-Instalador** y haz doble clic en **INSTALAR BookingRD**.
4. Si aparece "Windows protegió su PC", pulsa **Más información > Ejecutar de todas formas**.
5. Pulsa **Sí** cuando Windows pida permiso y espera a que diga "BookingRD quedó instalado" (de 3 a 15 minutos). La página se abre sola en http://localhost:3000.

Requisitos: Windows 10 u 11 de 64 bits, internet durante la instalación y unos 3 GB libres en el disco C:. El instalador instala Node.js y SQL Server Express si faltan, crea la base de datos con los datos de ejemplo y deja el acceso **BookingRD** en el escritorio.

Para usarla después: acceso **BookingRD** del escritorio o **INICIAR BookingRD**.

## Cuentas y tarjetas de prueba

| Rol | Correo | Contraseña |
|---|---|---|
| Administración | admin@bookingrd.com | Admin123! |
| Viajero | cliente@bookingrd.com | Cliente123! |
| Empresa | empresa@bookingrd.com | Empresa123! |

Tarjeta aprobada: 4242 4242 4242 4242, vence 12/30, CVV 123. Los pagos son una simulación.

Más detalles en `BookingRD-Instalador/LEEME.txt`.
