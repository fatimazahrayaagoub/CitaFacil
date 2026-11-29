# CitaFácil

**Proyecto intermodular · 2.º DAM · IES Juan Bosco · Curso 2026-2027**

CitaFácil es una aplicación multiplataforma para que distintos negocios puedan gestionar sus servicios, horarios y citas, mientras sus clientes consultan la disponibilidad y reservan desde una aplicación Android.

## Estado

Anteproyecto (Hito 1). El alcance, las tecnologías y el modelo de datos son una propuesta inicial pendiente de revisión y aprobación de la profesora. Este repositorio contiene documentación y un primer borrador SQL; todavía no contiene una aplicación ejecutable.

## Tecnologías previstas

- MySQL para la base de datos.
- Java y Spring Boot para la API REST.
- Android con Kotlin para la aplicación móvil.
- Odoo para un módulo empresarial propio.
- Swagger / OpenAPI para documentar la API.
- Git y GitHub para control de versiones.

## Estructura

- `docs/memoria.md`: memoria inicial del proyecto.
- `database/scriptCitaFacil.sql`: borrador del modelo relacional.
- `api/`: futura API REST.
- `android/`: futura aplicación Android.
- `odoo/`: futuro módulo de Odoo.
- `presentacion/`: material para la defensa.

## Base de datos

Con MySQL 8 o posterior, el borrador se puede ejecutar con:

```bash
mysql -u usuario -p < database/scriptCitaFacil.sql
```

El esquema es preliminar y deberá evolucionar para representar intervalos de reserva, evitar solapamientos y contemplar horarios recurrentes y excepciones.

## Seguridad

No subir contraseñas, tokens ni credenciales reales. Las contraseñas se almacenarán como hashes seguros. Los datos de prueba deben ser ficticios.

## Autoría y uso de IA

Completar los datos de autoría y declarar en la memoria las herramientas de IA utilizadas, las tareas realizadas con ellas y la revisión y adaptación de sus resultados.
