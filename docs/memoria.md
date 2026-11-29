# CitaFácil

![Logotipo](img/logo.png)

**Proyecto intermodular · 2.º Desarrollo de Aplicaciones Multiplataforma**  
**IES Juan Bosco · Curso 2026-2027**

**Autor/a:** Fátima Zahra Yaagoub  
**Repositorio:** https://github.com/fatimazahrayaagoub/CitaFacil

---

## Índice

1. [Introducción](#1-introducción)
2. [Análisis de requerimientos](#2-análisis-de-requerimientos)
3. [Diseño y planificación](#3-diseño-y-planificación)
4. [Implementación y pruebas](#4-implementación-y-pruebas)
5. [Documentación](#5-documentación)
6. [Mantenimiento y evolución](#6-mantenimiento-y-evolución)
7. [Conclusiones](#7-conclusiones)
8. [Declaración de uso de IA generativa](#8-declaración-de-uso-de-ia-generativa)
9. [Bibliografía y referencias](#9-bibliografía-y-referencias)

---

## 1. Introducción

### 1.1. Presentación del proyecto

CitaFácil será una aplicación multiplataforma para que distintos tipos de negocios puedan organizar sus servicios, horarios y citas. Los clientes podrán consultar los negocios y servicios disponibles, ver los horarios y reservar citas desde una aplicación Android.

La aplicación contará con una base de datos relacional para almacenar la información, una API REST propia para acceder a ella y un cliente Android que consumirá dicha API. Además, el proyecto incluirá un módulo propio de Odoo relacionado con la gestión de citas.

La idea es que la aplicación pueda utilizarse en diferentes negocios que trabajen mediante reservas, sin estar limitada a un sector concreto.

### 1.2. Objetivos del proyecto

**Objetivo general:**

Diseñar y desarrollar una aplicación que facilite la gestión de citas entre negocios y clientes, centralizando la información de servicios, horarios y reservas.

**Objetivos específicos:**

- Permitir el registro y el inicio de sesión de los usuarios.
- Diferenciar los permisos de clientes y administradores.
- Permitir la gestión de negocios y de los servicios que ofrecen.
- Consultar horarios y disponibilidad para solicitar citas.
- Permitir consultar y gestionar las reservas.
- Almacenar la información en una base de datos relacional.
- Desarrollar una API REST propia que intercambie información mediante JSON.
- Crear una aplicación Android que consuma la API.
- Desarrollar un módulo propio de Odoo integrado con el proyecto.

### 1.3. Justificación del proyecto

En muchos negocios, la organización de citas se realiza mediante llamadas, mensajes o anotaciones manuales. Esto puede dificultar la consulta de los horarios disponibles, provocar errores al apuntar reservas y hacer más complicado llevar un seguimiento de las citas.

CitaFácil pretende reunir en una misma aplicación la información de los negocios, sus servicios, sus horarios y las reservas de los clientes. De esta forma, los clientes podrán consultar la disponibilidad y solicitar una cita, mientras que los negocios tendrán un espacio centralizado desde el que organizar sus reservas.

He elegido esta temática porque es una necesidad que aparece en muchos tipos de negocios y permite desarrollar una aplicación completa, aplicando los conocimientos de bases de datos, servicios, interfaces, Android y sistemas de gestión empresarial trabajados durante el ciclo.

---

## 2. Análisis de requerimientos

### 2.1. Identificación de necesidades y requerimientos

Este apartado se completará en el siguiente hito, cuando se concreten los requisitos funcionales y no funcionales de la aplicación.

**Requisitos funcionales**

| Código | Descripción | Prioridad |
|---|---|---|
| RF01 | Pendiente de concretar | Alta |

**Requisitos no funcionales**

| Código | Descripción |
|---|---|
| RNF01 | Pendiente de concretar |

### 2.2. Identificación del público

Pendiente de desarrollar.

### 2.3. Estudio de mercado y competencia

Pendiente de desarrollar.

| Aplicación | Puntos fuertes | Puntos débiles | Diferencia con mi proyecto |
|---|---|---|---|
| Pendiente | | | |

### 2.4. Protección de datos

Pendiente de desarrollar en la fase de análisis. Se identificarán los datos personales que se necesiten, su finalidad y las medidas para protegerlos, teniendo en cuenta el RGPD. Los datos utilizados para las pruebas serán ficticios.

---

## 3. Diseño y planificación

### 3.1. Arquitectura del proyecto

La arquitectura prevista estará formada por una aplicación Android que se comunicará mediante HTTP y JSON con una API REST desarrollada con Spring Boot. La API accederá a una base de datos MySQL. También se desarrollará un módulo propio de Odoo relacionado con la gestión del proyecto.

```mermaid
flowchart LR
    A[Aplicación Android] -->|HTTP / JSON| B[API REST]
    B --> C[(Base de datos MySQL)]
    D[Módulo propio de Odoo] -. Integración por definir .-> B
```

**Tecnologías previstas**

| Componente | Tecnología | Uso previsto |
|---|---|---|
| Base de datos | MySQL | Almacenamiento relacional de usuarios, negocios, servicios, horarios y citas. |
| Acceso a datos | Spring Data JPA / Hibernate | Acceso a MySQL desde Java mediante ORM. |
| API REST | Java con Spring Boot | Servicios HTTP con respuestas JSON. |
| Cliente móvil | Android con Kotlin | Aplicación móvil para consultar y gestionar citas. |
| Módulo empresarial | Odoo | Desarrollo de un módulo propio relacionado con las citas. |
| Documentación de API | Swagger / OpenAPI | Documentación de los endpoints. |

Estas tecnologías son una propuesta inicial para el anteproyecto y quedan pendientes del visto bueno de la profesora.

### 3.2. Modelo de datos

Como primer boceto, se proponen las siguientes tablas:

| Tabla | Finalidad | Campos principales previstos |
|---|---|---|
| `usuarios` | Almacenar los datos de las cuentas de usuario. | `id` (PK), `nombre`, `email`, `password_hash`, `fecha_registro` |
| `negocios` | Almacenar los negocios registrados. | `id` (PK), `nombre`, `descripcion`, `email_contacto`, `fecha_alta` |
| `usuarios_negocios` | Relacionar usuarios con negocios y definir su rol. | `id` (PK), `usuario_id` (FK), `negocio_id` (FK), `rol` |
| `servicios` | Guardar los servicios que ofrece cada negocio. | `id` (PK), `negocio_id` (FK), `nombre`, `descripcion`, `duracion_minutos`, `precio` |
| `horarios` | Guardar franjas horarias de los negocios. | `id` (PK), `negocio_id` (FK), `fecha`, `hora_inicio`, `hora_fin` |
| `citas` | Guardar las reservas realizadas por los clientes. | `id` (PK), `usuario_id` (FK), `servicio_id` (FK), `horario_id` (FK), `estado`, `fecha_creacion` |

**Relaciones iniciales previstas:**

- Un usuario podrá estar relacionado con varios negocios y un negocio podrá tener varios usuarios. Esta relación N:M se resolverá mediante `usuarios_negocios`.
- Un negocio podrá tener varios servicios.
- Un negocio podrá definir varios horarios.
- Un usuario podrá realizar varias citas.
- Un servicio podrá estar asociado a varias citas.
- Cada cita se relacionará con un usuario, un servicio y una franja horaria.

El diseño es un primer boceto y podrá modificarse cuando se definan todos los requisitos y las reglas de reserva.

### 3.3. Diseño de la API

Pendiente de desarrollar. Se definirán los endpoints cuando se concrete el análisis de requerimientos.

| Método | Endpoint | Descripción | Requiere rol |
|---|---|---|---|
| | Pendiente | Pendiente | |

### 3.4. Diseño de la interfaz de usuario

Pendiente de desarrollar. Se preparará un prototipo previo y una guía de estilo con colores, tipografías, logotipo y criterios de usabilidad y accesibilidad.

### 3.5. Planificación de tareas y recursos

Pendiente de concretar en los siguientes hitos.

---

## 4. Implementación y pruebas

### 4.1. Desarrollo de las funcionalidades

Pendiente. En el Hito 1 todavía no se ha comenzado la implementación funcional.

### 4.2. Seguridad

Pendiente de implementar y documentar durante el desarrollo. Se tendrá en cuenta el almacenamiento de contraseñas mediante hash, la protección de credenciales y el control de acceso según los roles.

### 4.3. Pruebas unitarias y de integración

Pendiente. Las pruebas se definirán y documentarán cuando se implemente la API y la aplicación cliente.

| Código | Qué se prueba | Resultado esperado | Resultado obtenido |
|---|---|---|---|
| | Pendiente | | |

### 4.4. Corrección de errores y optimización

Pendiente.

---

## 5. Documentación

### 5.1. Documentación técnica

Pendiente.

### 5.2. Manual de usuario

Pendiente.

### 5.3. Manual de instalación y configuración

Pendiente.

---

## 6. Mantenimiento y evolución

### 6.1. Posibles mejoras

Pendiente.

### 6.2. Actualizaciones futuras

Pendiente.

---

## 7. Conclusiones

Pendiente de completar al finalizar el proyecto.

### 7.1. Evaluación del proyecto

Pendiente.

### 7.2. Cumplimiento de objetivos y requisitos

Pendiente de completar al finalizar el desarrollo.

| Objetivo / requisito | ¿Cumplido? | Observaciones |
|---|---|---|
| | | |

### 7.3. Lecciones aprendidas y recomendaciones

Pendiente.

---

## 8. Declaración de uso de IA generativa

Para la preparación de este anteproyecto se ha utilizado ChatGPT como apoyo para organizar la estructura inicial de la memoria, redactar una primera propuesta de descripción y objetivos, plantear tecnologías y elaborar un primer boceto del modelo de datos. El contenido debe ser revisado y comprendido por la autora, que adaptará las decisiones y comprobará los resultados durante el desarrollo.

| Herramienta | Uso | Parte del proyecto | Revisión / adaptación realizada |
|---|---|---|---|
| ChatGPT (OpenAI) | Apoyo en la organización y redacción inicial del anteproyecto y propuesta de modelo de datos. | README, introducción, tecnologías previstas y primer boceto de tablas. | La autora debe revisar el contenido, adaptarlo a las indicaciones de la profesora y ser capaz de explicar las decisiones tomadas. |

---

## 9. Bibliografía y referencias

Pendiente de completar conforme se consulten recursos técnicos durante el desarrollo.
