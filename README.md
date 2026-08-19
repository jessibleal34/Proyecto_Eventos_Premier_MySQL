# Sistema de Gestión de Reservas - Eventos Premier S.A.S.

## Descripción del proyecto

Eventos Premier S.A.S. es una empresa dedicada al alquiler de salones para reuniones, fiestas, conferencias y diferentes tipos de eventos. El objetivo de este proyecto es diseñar e implementar una base de datos relacional en MySQL que permita digitalizar y organizar la información relacionada con los salones, clientes, reservas y pagos. El sistema permite controlar la disponibilidad de los salones, calcular automáticamente el valor de las reservas, registrar pagos, generar auditorías de cambios de precios y realizar consultas para apoyar la gestión administrativa de la empresa.

## Objetivo general

Diseñar e implementar una base de datos relacional en MySQL que permita gestionar de manera organizada las reservas de salones, clientes, pagos y disponibilidad de Eventos Premier S.A.S., aplicando funciones, triggers, vistas y consultas SQL.

## Objetivos específicos

Registrar y administrar los salones disponibles, almacenar la información de los clientes, gestionar las reservas realizadas, registrar los pagos asociados a cada reserva, calcular automáticamente el valor de las reservas incluyendo el IVA del 19%, verificar la disponibilidad de los salones, actualizar automáticamente el estado de los salones mediante triggers, registrar los cambios realizados en los precios de los salones y generar consultas para analizar la información del sistema.

## Estructura de la base de datos

La base de datos se llama `eventos_premier` y está compuesta por las tablas `salones`, `clientes`, `reservas`, `pagos` y `auditoria_precios`.

La tabla `salones` almacena la información de cada salón, incluyendo su nombre, capacidad, precio por hora, estado y encargado responsable. La tabla `clientes` almacena los datos de las personas o empresas que realizan las reservas, incluyendo nombre completo, identificación, teléfono, correo electrónico y tipo de cliente. La tabla `reservas` registra las reservas realizadas, incluyendo fecha y hora de inicio, fecha y hora de finalización, cliente asociado, salón reservado, total de horas, valor total y estado de la reserva. La tabla `pagos` registra los pagos realizados por cada reserva, incluyendo fecha, monto y método de pago. Finalmente, la tabla `auditoria_precios` almacena los cambios realizados en el precio por hora de los salones, registrando el usuario, la fecha, el valor anterior y el nuevo valor.

Las relaciones principales del sistema permiten que un cliente pueda realizar varias reservas, que un salón pueda tener varias reservas en diferentes fechas y que una reserva pueda tener uno o varios pagos. Estas relaciones se implementan mediante llaves primarias y llaves foráneas.

## Modelo Entidad-Relación

El siguiente diagrama representa la estructura de la base de datos de Eventos Premier S.A.S., mostrando las entidades principales, sus atributos y las relaciones entre ellas.

<p align="center">
  <img src="img/Captura de pantalla 2026-08-19 120337.png" width="400">
</p>


## Funciones

El sistema cuenta con dos funciones principales. La función `calcular_total_reserva` recibe el precio por hora y la cantidad de horas y devuelve el valor total de la reserva incluyendo el IVA del 19%. Por ejemplo:

`SELECT calcular_total_reserva(100000, 4);`

Esta operación calcula un total de $476.000.

<p align="center">
  <img src="img/Total_Reservas.png" width="400">
</p>


La función `verificar_disponibilidad` recibe el identificador del salón, la fecha y hora de inicio y la fecha y hora de finalización. La función devuelve `1` cuando el salón está disponible y `0` cuando existe una reserva que ocupa ese horario. Un ejemplo de uso es:


`SELECT verificar_disponibilidad(1, '2026-08-25 08:00:00', '2026-08-25 12:00:00');`

<p align="center">
  <img src="img/consulta_de _salones.png" width="400">
</p>


## Triggers

El sistema utiliza tres triggers principales. El trigger `actualizar_estado_salon_trigger` se ejecuta automáticamente después de registrar una nueva reserva y cambia el estado del salón a "Ocupado". El trigger `liberar_salon_trigger` se ejecuta después de eliminar una reserva y cambia nuevamente el estado del salón a "Disponible". El trigger `auditoria_precios_trigger` se ejecuta cuando se modifica el precio por hora de un salón y registra automáticamente el usuario, la fecha del cambio, el precio anterior y el nuevo precio. Para realizar esta auditoría se utilizan las palabras clave `OLD` y `NEW`, que permiten acceder a los valores anteriores y nuevos de los registros.

<p align="center">
  <img src="img/Trigger_precios.png" width="400">
</p>


## Vista

El proyecto cuenta con la vista `vista_resumen_reservas`, la cual permite consultar de manera sencilla la información principal de las reservas. Esta vista muestra el identificador de la reserva, nombre del cliente, nombre del salón, fecha de inicio, fecha de finalización, valor total y estado de la reserva. Para consultar la vista se utiliza:

`SELECT * FROM vista_resumen_reservas;`

<p align="center">
  <img src="img/vista de reservas .png" width="400">
</p>


## Consultas SQL

Se implementaron diferentes consultas para obtener información útil del sistema. Entre ellas se encuentra la consulta de reservas realizadas dentro de un rango de fechas utilizando `BETWEEN`, la consulta de salones que tienen una capacidad mayor a determinada cantidad de personas y que se encuentran disponibles, y la consulta de clientes corporativos que han realizado más de tres reservas utilizando `COUNT`, `GROUP BY` y `HAVING`. También se utilizan conceptos como `JOIN`, subconsultas y funciones de agregación para analizar la información almacenada.

<p align="center">
  <img src="img/Reservas_between.png" width="400">
</p>


## Usuarios y permisos

El sistema cuenta con dos usuarios de ejemplo para controlar el acceso a la base de datos. El usuario `admin_eventos` tiene todos los privilegios sobre la base de datos `eventos_premier`, por lo que puede consultar, insertar, actualizar y eliminar información, además de crear y modificar objetos de la base de datos. El usuario `consulta_eventos` solamente tiene permiso `SELECT`, por lo que puede consultar la información de la base de datos, pero no puede insertar, actualizar ni eliminar registros.
<p align="center">
  <img src="img/Creacion_User_Permisos.png" width="400">
</p>


## Organización de los archivos

El proyecto está organizado en diferentes archivos SQL para facilitar su ejecución y mantenimiento. El archivo `database.sql` contiene la creación de la base de datos, las tablas, las llaves primarias, las llaves foráneas y los datos de prueba. El archivo `users.sql` contiene la creación de los usuarios y la asignación de permisos. El archivo `functions.sql` contiene las funciones personalizadas `calcular_total_reserva` y `verificar_disponibilidad`. El archivo `triggers.sql` contiene los triggers utilizados para actualizar el estado de los salones y realizar la auditoría de precios. El archivo `views_and_queries.sql` contiene la vista y las consultas SQL requeridas. Finalmente, el archivo `README.md` contiene la documentación del proyecto.

## Instrucciones de ejecución

Para ejecutar correctamente el proyecto se recomienda seguir el siguiente orden: primero ejecutar `database.sql` para crear la base de datos, las tablas y los datos de prueba; posteriormente ejecutar `users.sql` para crear los usuarios y asignar sus permisos; después ejecutar `functions.sql` para crear las funciones; luego ejecutar `triggers.sql` para crear los triggers; y finalmente ejecutar `views_and_queries.sql` para crear la vista y realizar las consultas.

## Evidencias

Como evidencia del funcionamiento del proyecto se pueden incluir capturas de pantalla de la creación de la base de datos y las tablas, inserción de datos, ejecución de las funciones, funcionamiento de los triggers, consulta de la vista, ejecución de las consultas SQL y creación y permisos de los usuarios.

## Posibles mejoras futuras

En futuras versiones del sistema se podría implementar un sistema de autenticación para empleados, un panel administrativo, un calendario visual para las reservas, notificaciones automáticas, cancelación automática de reservas, generación de facturas, reportes de ingresos, control de mantenimiento de los salones e integración con una aplicación web.

## Autor

Jessica Urrego

Proyecto académico desarrollado para el aprendizaje y aplicación de conceptos de bases de datos relacionales utilizando MySQL.

## Tecnologías utilizadas

MySQL, MySQL Workbench, SQL, Git y GitHub.