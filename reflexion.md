# Mi Reflexión Personal: Diseño y Creación de la Base de Datos

En este documento explico cómo diseñé la base de datos para la biblioteca, por qué la organicé de esta manera, las restricciones que apliqué y las complicaciones que tuve durante el proceso de aprendizaje.

---

## 1. 
Para que la base de datos no tuviera datos repetidos ni errores al guardar la información, la organicé siguiendo las siguientes formas:

* **Primera Forma** Me aseguré de que cada celda de las tablas tuviera un único valor, y que cada tabla tuviera una clave primaria clara (como `id_categoria`, `id_libro`, etc.). Por ejemplo, no guardé varios autores en una sola fila, sino que cada autor tiene su propio registro.
* **Segunda Forma:** Como utilicé claves primarias simples de un solo campo (tipo `INT PRIMARY KEY` para cada tabla), no tengo claves compuestas, ya que todos los datos de un libro o de un préstamo dependen completamente de su clave única.
* **Tercera Forma+:** Separé la información en varias tablas para evitar dependencias indirectas. En vez de guardar el nombre del autor y el nombre de la categoría directamente dentro de la tabla `libros`, creé las tablas independientes `autores` y `categorias` y las conecté con llaves foráneas (`id_autor` e `id_categoria`). Así, si un autor cambia de nombre, solo lo corrijo en un solo lugar y no libro por libro.

---

## 2. Restricciones y Reglas que Apliqué

Para obligar a la base de datos a mantener los datos limpios y evitar errores humanos, configuré las siguientes restricciones básicas en las tablas:
* **Claves Únicas (`UNIQUE`):** Hice que el correo del usuario y el ISBN del libro fueran únicos. Si alguien intenta registrar dos veces el mismo libro o el mismo correo, el sistema lo bloquea.
* **Datos Obligatorios (`NOT NULL`):** Obligué a que campos clave como los nombres, títulos y llaves foráneas no puedan quedar vacíos.
* **Validaciones (`CHECK`):** 
  - Validé que la fecha de devolución esperada no pueda ser del pasado o menor a la fecha del préstamo.
  - Restringí el estado del préstamo para que **solo** acepte las palabras `'ACTIVO'`, `'DEVUELTO'` o `'VENCIDO'`.

---

## 3. Complicaciones que Tuve en el Proceso

Durante la realización de este mini-proyecto me topé con varios problemas prácticos:

1. **Confusión en pgAdmin:** Al abrir la herramienta de consultas de pgAdmin, pegué por error el nombre del archivo (`consultas_validaciones.sql`) pensando que el programa lo leería directamente, lo cual me botó un error de sintaxis. Entendí que la herramienta de consultas necesita que copiemos y peguemos el código SQL completo que está dentro del archivo para poder ejecutarlo.
2. **El uso de identificadores descriptivos:** En un inicio usamos nombres de ID genéricos (solo `id`), pero al hacer las uniones (`JOIN`) se me hacía confuso. Cambiar las claves a un estilo más explícito como `id_categoria` o `id_autor` me ayudó muchísimo a entender mejor cómo se conectan las tablas en las consultas.

---

## 4. Conclusión Breve

Crear esta base de datos me sirvió para entender que diseñar de forma ordenada normalizando evita muchos dolores de cabeza con datos duplicados o inconsistentes en el futuro. Además, el uso de **Docker** fue de gran ayuda, ya que me permitió tener mi base de datos de PostgreSQL y pgAdmin funcionando de inmediato con un solo comando, sin tener que hacer configuraciones complicadas en mi computadora.
