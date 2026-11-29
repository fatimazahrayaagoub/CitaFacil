# Memoria del proyecto CitaFácil

**Proyecto intermodular · 2.º DAM**  
**IES Juan Bosco · Curso 2026-2027**  
**Autor/a:** [Nombre y apellidos]  
**Fecha:** [Fecha de entrega]

## 1. Introducción

### 1.1. Presentación

CitaFácil es una aplicación multiplataforma orientada a la gestión y reserva de citas para distintos tipos de negocios. Su enfoque será general, de modo que pueda adaptarse a actividades profesionales diferentes y no quede limitada a un único sector.

Los negocios podrán gestionar su información, definir los servicios que ofrecen, configurar horarios y consultar las reservas recibidas. Los clientes podrán registrarse, consultar servicios y disponibilidad y solicitar, modificar o cancelar sus citas desde una aplicación móvil Android.

El sistema estará formado por una base de datos relacional, una API REST propia y una aplicación cliente Android. También se desarrollará un módulo propio de Odoo relacionado con la gestión empresarial del proyecto.

### 1.2. Objetivos

**Objetivo general:** diseñar y desarrollar una aplicación multiplataforma que facilite la gestión de la disponibilidad y las reservas de citas entre negocios y clientes.

**Objetivos específicos:**
- Permitir el registro, inicio de sesión y gestión de usuarios.
- Diferenciar los permisos de clientes y administradores.
- Permitir que los negocios gestionen sus servicios.
- Configurar horarios y disponibilidad.
- Facilitar la creación, consulta, modificación y cancelación de citas.
- Centralizar los datos en una base de datos relacional.
- Desarrollar una API REST con peticiones HTTP y respuestas JSON.
- Crear una aplicación Android usable y accesible.
- Incorporar un módulo propio de Odoo.
- Realizar pruebas de la lógica principal de la API y de los formularios y vistas.

### 1.3. Justificación

La gestión de citas mediante llamadas, mensajes o anotaciones manuales puede dificultar la consulta de disponibilidad, la organización de horarios y el seguimiento de reservas. CitaFácil propone centralizar este proceso en una aplicación. Su enfoque general permitirá utilizar el sistema en diferentes tipos de negocios que trabajen mediante citas.

El proyecto permite aplicar de forma integrada conocimientos del ciclo de Desarrollo de Aplicaciones Multiplataforma: bases de datos, programación de servicios, desarrollo Android, diseño de interfaces y sistemas de gestión empresarial.

## 2. Tecnologías previstas

| Parte | Tecnología prevista | Justificación |
|---|---|---|
| Base de datos | MySQL | Sistema gestor relacional para usuarios, negocios, servicios, horarios y citas. |
| Acceso a datos | Spring Data JPA / Hibernate | Acceso a la base de datos desde Java mediante ORM. |
| API REST | Java + Spring Boot | Exposición de operaciones mediante HTTP y JSON. |
| Cliente móvil | Android + Kotlin | Aplicación móvil para consultar disponibilidad y gestionar reservas. |
| Gestión empresarial | Odoo | Desarrollo de un módulo propio relacionado con la gestión de citas. |
| Documentación API | Swagger / OpenAPI | Documentar y probar endpoints. |
| Control de versiones | Git + GitHub | Registrar cambios y organizar el trabajo. |

Estas tecnologías son una propuesta inicial y quedan sujetas al visto bueno de la profesora.

## 3. Alcance funcional previsto

### 3.1. Clientes
- Crear una cuenta e iniciar sesión.
- Consultar negocios y servicios.
- Consultar horarios disponibles.
- Reservar una cita.
- Consultar próximas citas e historial.
- Modificar o cancelar sus reservas según las condiciones que se definan.

### 3.2. Negocios y administración
- Gestionar los datos del negocio.
- Crear, consultar, modificar y eliminar servicios.
- Configurar horarios y disponibilidad.
- Consultar las citas recibidas.
- Cambiar el estado de una cita.
- Gestionar usuarios y permisos.

### 3.3. Roles previstos
- **Cliente:** consulta servicios y disponibilidad y gestiona sus propias reservas.
- **Administrador del negocio:** gestiona servicios, horarios y citas de su negocio.
- **Administrador del sistema:** mantiene la configuración general y gestiona usuarios y negocios de la plataforma.

## 4. Primer diseño de la base de datos

| Tabla | Finalidad | Campos principales previstos |
|---|---|---|
| `usuarios` | Datos de acceso y perfil | `id`, `nombre`, `email`, `password_hash`, `fecha_registro` |
| `negocios` | Negocios registrados | `id`, `nombre`, `descripcion`, `email_contacto`, `fecha_alta` |
| `usuarios_negocios` | Relaciona usuarios con negocios y su rol | `id`, `usuario_id`, `negocio_id`, `rol` |
| `servicios` | Servicios ofrecidos por cada negocio | `id`, `negocio_id`, `nombre`, `descripcion`, `duracion_minutos`, `precio` |
| `horarios` | Franjas de disponibilidad | `id`, `negocio_id`, `fecha`, `hora_inicio`, `hora_fin` |
| `citas` | Reservas de los clientes | `id`, `usuario_id`, `servicio_id`, `horario_id`, `estado`, `fecha_creacion` |

### 4.1. Relaciones iniciales

- Un usuario puede estar relacionado con varios negocios y un negocio puede tener varios usuarios: relación N:M mediante `usuarios_negocios`.
- Un negocio puede ofrecer varios servicios: relación 1:N con `servicios`.
- Un negocio puede definir varias franjas horarias: relación 1:N con `horarios`.
- Un usuario puede realizar varias citas: relación 1:N con `citas`.
- Un servicio puede aparecer en varias citas: relación 1:N con `citas`.
- Una franja horaria podrá asociarse a una cita, según las reglas de disponibilidad que se implementen.

Este diseño es preliminar. Durante el desarrollo se concretará cómo evitar reservas simultáneas, representar la duración de los servicios y gestionar horarios recurrentes, pausas y excepciones.

## 5. Seguridad y protección de datos

Las contraseñas se almacenarán mediante una función de hash segura y nunca en texto plano. La API comprobará la identidad del usuario y sus permisos antes de permitir operaciones protegidas. Los administradores solo podrán gestionar los datos de los negocios para los que tengan autorización.

No se subirán credenciales ni tokens al repositorio. Se utilizarán archivos de configuración locales excluidos mediante `.gitignore` y se proporcionarán archivos de ejemplo sin valores secretos.

Los datos de prueba serán ficticios. Si se almacenan datos personales, la memoria final describirá qué datos se recogen, con qué finalidad y qué medidas se aplican para protegerlos, teniendo en cuenta el RGPD.

## 6. Plan inicial de trabajo

1. Revisar el anteproyecto y obtener el visto bueno de la profesora.
2. Detallar requisitos y diseñar el modelo entidad-relación.
3. Crear la base de datos y el script SQL.
4. Implementar la API REST y sus pruebas.
5. Diseñar e implementar la aplicación Android.
6. Desarrollar el módulo propio de Odoo.
7. Integrar y probar los componentes.
8. Completar la memoria y preparar la presentación y defensa.

## 7. Uso de inteligencia artificial generativa

[Completar: indicar las herramientas de IA utilizadas, las tareas en las que se han empleado, las partes afectadas y cómo se han revisado, comprobado y adaptado los resultados.]

## 8. Plan inicial de pruebas

Se propone probar el registro y acceso de usuarios, la separación de permisos, la creación y modificación de servicios, la consulta de disponibilidad y la creación, modificación y cancelación de citas. También se comprobará que no se permitan reservas incompatibles para una misma disponibilidad. Los casos concretos y sus resultados se documentarán durante el desarrollo.

## 9. Estado del anteproyecto

Este documento describe una propuesta inicial para el Hito 1. La temática, las tecnologías y el diseño preliminar de datos deberán ser revisados por la profesora antes de continuar con el desarrollo.
