# CitaFácil

**Proyecto intermodular · 2.º DAM · IES Juan Bosco · Curso 2026-2027**

CitaFácil es una propuesta de aplicación multiplataforma para que distintos negocios puedan organizar sus servicios, horarios y citas, y para que los clientes consulten disponibilidad y soliciten reservas desde Android.

## Estado del proyecto

Anteproyecto del Hito 1. La temática, las tecnologías y el primer boceto de la base de datos están pendientes de revisión y visto bueno de la profesora. Este repositorio todavía no contiene una aplicación funcional.

## Memoria

La memoria del proyecto está en [docs/memoria.md](docs/memoria.md).

## Tecnologías previstas

- **Base de datos:** MySQL.
- **API REST:** Java con Spring Boot.
- **Acceso a datos:** Spring Data JPA / Hibernate.
- **Cliente móvil:** Android con Kotlin.
- **Módulo empresarial:** módulo propio de Odoo.
- **Documentación de API:** Swagger / OpenAPI.

Estas tecnologías son una propuesta inicial pendiente de aprobación.

## Estructura del repositorio

- `docs/memoria.md`: memoria del proyecto.
- `database/scriptCitaFacil.sql`: primer borrador del esquema relacional.
- `api/`: futura API REST.
- `android/`: futura aplicación Android.
- `odoo/`: futuro módulo de Odoo.
- `presentacion/`: material para la defensa.

## Puesta en marcha

En esta fase no hay una aplicación ejecutable. El archivo SQL es un borrador inicial del modelo de datos y se revisará durante el análisis y diseño.

## Seguridad

No se deben subir contraseñas, tokens ni credenciales reales al repositorio. Los datos utilizados para pruebas serán ficticios.

## Uso de IA

Se ha utilizado ChatGPT como apoyo para preparar el anteproyecto. El uso se declara y describe en el apartado 8 de la memoria.
