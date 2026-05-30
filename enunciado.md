# Mini-proyecto: Sistema Básico de Biblioteca Académica

## Contexto
Una institución educativa necesita una base de datos inicial para gestionar los préstamos de libros de su biblioteca.

Actualmente, la información se maneja en hojas de cálculo, lo que genera problemas como:
* Registros duplicados.
* Libros prestados sin trazabilidad.
* Usuarios sin identificación clara.
* Dificultad para saber qué libros están disponibles.
* Falta de control sobre fechas de préstamo y devolución.

El aprendiz debe diseñar e implementar una primera versión relacional del sistema.

---

## Requisitos Funcionales
El sistema debe permitir almacenar información sobre:
1. **Usuarios** de la biblioteca.
2. **Libros**.
3. **Autores**.
4. **Categorías**.
5. **Préstamos** (Estado de los préstamos, fecha de préstamo, fecha esperada de devolución, fecha real de devolución).

---

## Tablas Mínimas Requeridas
El aprendiz debe crear como mínimo las siguientes tablas:

| Tabla | Propósito |
| :--- | :--- |
| **usuarios** | Personas que pueden solicitar préstamos de libros |
| **libros** | Libros disponibles en la biblioteca |
| **autores** | Autores de los libros |
| **categorias** | Clasificación temática de los libros |
| **prestamos** | Registro de préstamos realizados |

---

## Reglas Mínimas
* Todo usuario debe tener un correo único.
* Todo libro debe tener un ISBN único.
* Un libro pertenece a una categoría.
* Un libro tiene un autor principal.
* Un préstamo pertenece a un usuario.
* Un préstamo pertenece a un libro.
* No se puede registrar un préstamo para un usuario inexistente.
* No se puede registrar un préstamo para un libro inexistente.
* La fecha esperada de devolución debe ser posterior o igual a la fecha de préstamo.
* El estado del préstamo solo puede ser **ACTIVO**, **DEVUELTO** o **VENCIDO**.

---

## Entregables del Aprendiz
Estructura de archivos esperada en el repositorio:
```text
mini-proyecto/
├─ enunciado.md
├─ script_creacion_tablas.sql
├─ script_insercion_datos.sql
├─ consultas_validacion.sql
└─ reflexion.md
```

> [!NOTE]
> El aprendiz debe entregar un documento con la explicación línea por línea de las tablas, restricciones, índices y consultas implementadas. Debe llevar pantallazos de las consultas hechas en pgAdmin y una portada de presentación.

---

## Consultas Mínimas Solicitadas
El aprendiz debe entregar consultas SQL para:
1. Listar todos los libros con su autor y categoría.
2. Listar todos los préstamos activos.
3. Consultar los préstamos de un usuario específico.
4. Identificar libros que no tienen préstamos activos.
5. Contar cuántos préstamos tiene cada usuario.
6. Consultar préstamos vencidos según una fecha de referencia.
7. Mostrar libros prestados junto con la fecha esperada de devolución.
8. Mostrar usuarios ordenados por cantidad de préstamos.

---

## Criterios de Evaluación

| Criterio | Porcentaje |
| :--- | :--- |
| Tablas correctamente diseñadas | 20 % |
| Uso correcto de claves primarias | 10 % |
| Uso correcto de claves foráneas | 15 % |
| Restricciones NOT NULL, UNIQUE, CHECK | 15 % |
| Inserción de datos de prueba | 10 % |
| Consultas SQL solicitadas | 20 % |
| Organización del repositorio | 10 % |
| **Total** | **100 %** |
