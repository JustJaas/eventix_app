# Eventix

App de gestión de eventos hecha con **Flutter**, **Riverpod 3**, **go_router** y **Supabase**.
Permite registrarse, iniciar sesión, explorar y filtrar eventos, reservar entradas, simular la
compra y consultar el historial de reservas. Usa el sistema de diseño
[`app_ui_kit`](https://github.com/JustJaas/app_ui_kit).

<table>
  <tr>
    <td width="50%">
      <video src="https://github.com/user-attachments/assets/99954c5e-377c-4641-bc4c-fe67acb79410" controls width="100%"></video>
    </td>
    <td width="50%">
      <video src="https://github.com/user-attachments/assets/7f127a92-9d8a-4a57-81bd-baedfdc01a80" controls width="100%"></video>
    </td>
  </tr>
</table>

## Qué incluye

- Registro e inicio de sesión (Supabase Auth, correo y contraseña).
- Lista de eventos con filtros por **categoría**, **ciudad** y **fecha**.
- Detalle de evento con selector de cantidad (máximo 6 por reserva).
- Reserva de cupos, **compra simulada** (genera un ticket por cupo) y cancelación.
- "Mis reservas" con estados pendiente, confirmada y cancelada.
- Estados de carga, vacío y error en todas las pantallas (componentes del kit).
- Tema claro y oscuro.

## Requisitos

- Flutter con Dart `^3.12.2` (el que exige el kit).
- Una cuenta gratuita en [supabase.com](https://supabase.com).

## Puesta en marcha

1. **Genera las carpetas de plataforma** (el zip trae solo el código):
   ```bash
   flutter create --project-name eventix .
   ```
2. **Crea el proyecto en Supabase.** En *Authentication → Providers → Email* desactiva
   **Confirm email** (así el registro inicia sesión directo).
3. **Crea las tablas.** En *SQL Editor* ejecuta, en este orden, `supabase/schema.sql` y luego
   `supabase/seed.sql` (eventos de ejemplo).
4. **Configura las claves.** Copia `.env.example` a `.env` y completa
   `SUPABASE_URL` y `SUPABASE_ANON_KEY` (*Project Settings → API*). `.env` está en
   `.gitignore`.
5. **Ejecuta:**
   ```bash
   flutter pub get
   flutter run 
   ```

## Flujo de usuario

1. Sin sesión, el router redirige a **Iniciar sesión** o **Crear cuenta**.
2. Con sesión se abre **Eventos**: filtros arriba, lista abajo; tocar una tarjeta abre el **detalle**.
3. En el detalle se elige la cantidad y se pulsa **Reservar**: se crea una reserva *pendiente* y se
   retienen los cupos.
4. En la pantalla de la reserva se pulsa **Pagar y confirmar (simulado)**: pasa a *confirmada* y se
   generan los tickets. También se puede **cancelar** (se liberan los cupos).
5. **Mis reservas** lista el historial; **Perfil** permite cerrar sesión.


## Modelo de base de datos (Supabase)

| Tabla | Descripción |
|---|---|
| `profiles` | Nombre del usuario; se crea sola al registrarse (trigger). |
| `events` | Título, categoría, ciudad, lugar, fecha, precio, `capacity` y `available_seats`. |
| `reservations` | Usuario, evento, cantidad, total y estado (`pending`, `confirmed`, `cancelled`). |
| `tickets` | Un ticket con código por cada cupo de una reserva confirmada. |

**Seguridad.** Row Level Security activado: cada usuario solo lee sus reservas y tickets, y los
eventos son de solo lectura. La app **no puede escribir directamente** en esas tablas.

## Probar

```bash
flutter analyze
flutter test
```
