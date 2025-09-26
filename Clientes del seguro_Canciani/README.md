                              PROYECTO CLIENTES SEGUROS
## INDICE

- [Introduccion](#introduccion)
- [Objetivo](#objetivo)
- [Situacion problematica](#situacion-problematica)
- [Modelo de Negocio](#Modelo-de-negocio)
- [Descripcion de los archivos](#descripcion-de-los-archivos)
  - [Tablas](#tablas)
  - [Vistas](#vistas)
  - [Funciones](#funciones)
  - [Procedimientos almacenados](#procedimientos-almacenados)
  - [Transacciones](#transacciones)
  - [Backups](#backups)
- [Conclusiones](#conclusiones)

## Introduccion

El presente proyecto tiene como finalidad el desarrollo de una base de datos para una productora de seguros. La solución propuesta permitirá centralizar la información de clientes que poseen pólizas de distintas compañías y diferentes tipos de seguros, como automotor, de vida, de hogar, entre otros. También, permitirá identificar rápidamente el estado de cada póliza, ya sea vigente, vencida o próxima a vencer, optimizando los tiempos de gestión y atención al cliente.

## Objetivos

El objetivo de esta base de Datos es unificar la información de todos los clientes y sus pólizas, facilitando el acceso a información actualizada y confiable

## Situacion Problematica

Actualmente, la productora de seguros tiene los datos de cada clientes pero en distintas plataformas correspondientes a cada  compañías de seguros  ya que no están unificadas provoca que hayan dificultades a la hora de hacer una búsqueda rápida y logrando que se dificulte ver con precisión que palizas están vencidas o próximas a vencer.

## Modelo de negocio

La productora de seguros se comunica con los clientes de distintas compañías aseguradoras, ofreciendo pólizas según sus necesidades (hogar, auto, moto, etc.). Su trabajo consiste en registrar los datos del cliente, elegir la compañía, emitir la póliza y controlar su vigencia. Con la base de datos propuesta, todo este proceso estará unificado, permitiendo generar reportes y avisos de vencimiento para facilitar la gestión de los clientes.

## Descripcion de los archivos
A continuación se le realizara una breve descripción del contenido en la Base de datos. De acuerdo al proyecto de una aseguradora se tuvo en cuenta los siguientes datos.

### Tablas

-- USUARIO
Esta tabla almacena la información de cada cliente. Donde se hace hincapié en que el "id_usuario", "DNI", "email", "teléfono" son datos únicos para cada usuario registrado.

-- ASEGURADORA
La misma describirá las compañías de seguro que ofrecen en la asegura para después poder elegir la póliza de la empresa elegida.

-- TIPO DE SEGURO
Una vez elegida la aseguradora se tendrá en cuenta que tipo de seguro se tienen en cuenta (Vida, automovilístico, hogar, etc.). Para ello se crea esta tabla donde se describe cuales ofrecen.

-- POLIZAS
Esta almacenara la información de cada póliza contratada por un cliente. Haciendo hincapié el id_usuario, id_aseguradora y el tipo de seguro. También se hace hincapié en el número de póliza asignado para cada cliente junto con la fecha de inicio y la fecha de vigencia para poder llevar un control si su póliza esta "vencida" , "vigente" o "por vencer".

-- SINIESTRO
Se creó la tabla Siniestros para registrar los accidentes asociados a una póliza, vinculándolos mediante una clave foránea con la tabla Pólizas. Luego se insertó un siniestro con fecha y descripción detallada para la póliza con id 1, y finalmente se realizó una consulta con JOIN que une las tablas Usuario, Pólizas y Siniestros, mostrando en un solo resultado los datos personales del cliente, el número de póliza y la información del siniestro correspondiente.

-- OBSERVACIONES
Como es una asegurado donde trabajan dos o más empleados. En cada parte del cliente registrado tendrán un tabla llamada Observaciones en la cual cada uno podrá cargar algún dato relevante del usuario en caso de que otro colega no este enterado.

-- DOCUMENTACION DEL USUARIO.
Finalmente esta tabla es creada para que el usuario cargue a la base de datos alguna documentación importante en caso de le sea requerido.

### Vistas

1_ VISTA DE CLIENTES CON POLIZAS Y ASEGURADORA.
La primer Vista va a consistir en donde pueda ver a los clientes y las pólizas con su respectiva aseguradora, unificando en un solo resultado la información de distintas tablas.

2_ VISTAS DE POLIZAS VIGENTES.
La segunda vista se enfoca en obtener únicamente las pólizas activas, donde se filtrara las pólizas vigentes permitiendo más utilidad a la hora de verificar el estado "Vigente".

3_ VISTA DE POLIZAS VENCIDAS.
La tercer vista agregada me indica las pólizas vencidas. En ella se podrán distinguir y filtrar a los clientes donde tienen la póliza "vencida" para detectar que tienen que renovar póliza de seguro.

4_ VISTA DE HISTORIAL DE SINIESTRO.
La cuarta Vista me va a filtrar todos los siniestros ocurridos relacionados con la póliza y el cliente correspondiente, teniendo un historial de los mismo junto con la fecha del hecho y los datos adicionales del accidente.

### Funciones

1_ FUNCION dias_restantes_polizas
En la primer función se crearon funciones personalizadas en SQL para reutilizar cálculos: la primera (dias_restantes_poliza) devuelve cuántos días le quedan de vigencia a una póliza según su fecha de finalización. Permitiendo saber cuánto tiempo le queda al cliente con el estado "vigente", es importante para poder contactar con el usuario y que vaya pensando en la renovación de la misma. 

2_ FUNCION cantidad_siniestros_clientes.
La segunda función (cantidad_siniestros_cliente) informa cuántos siniestros tiene un cliente en base a las pólizas que posee; de esta manera se puede consultar esa información rápida y directamente sin tener que armar consultas largas cada vez que se lo requiera.

### Procedimientos Almacenados

1_ STORED PROCEDURES registrar_siniestros.
La primera (registrar_siniestro) permite cargar fácilmente un nuevo siniestro indicando la póliza, la fecha y la descripción, evitando tener que escribir la sentencia INSERT cada vez.

2_ STORED PROCEDURES actualizar_estados_polizas.
El segundo (actualizar_estados_polizas) revisa todas las pólizas y actualiza su estado a “VENCIDA” si ya caducaron o a “VIGENTE” si están dentro del período de vigencia, lo que mantiene la base de datos actualizada de forma automática sin la necesidad de cargarlo manualmente.

3_ STORED PROCEDURES obtener_resumen_usuario.
La tercera(obtener_resumen_usuario) consiste en agrupar en una sola consulta la información relevante de un cliente, datos personales, póliza, el estado de la misma y si posee algún siniestro. Esto permitirá un resumen claro y detallado de cada cliente.

### Transacciones

TRANSACCION JUNTO 
A través de un STORED PROCEDURES(registrar_siniestro_con_observacion) se registra un siniestro y al mismo tiempo se cargara una observación asociada, todo en una sola transacción. Esto asegura que siempre haya un vínculo entre ambas.

#### Trigger

1_ TRIGGER t_estado_poliza.
El trigger t_estado_poliza se ejecuta automáticamente cada vez que se inserta una nueva póliza en la tabla: antes de guardar el registro, revisa la fecha de finalización y asigna el estado inicial, marcándola como “VENCIDA” si ya está caducada o como “VIGENTE” si todavía tiene validez, evitando que el usuario lo cargue manualmente y reduciendo errores.

2_TRIGGER t_contar_siniestros.
El segundo trigger (t_contar_siniestros) me lleva un contador automático de siniestros asociado a cada póliza. Cada vez que se inserta un nuevo siniestro en la tabla Siniestros, el trigger actualiza de forma inmediata la columna cantidad_siniestros en la tabla Pólizas.

## Conclusiones

Como conclusión final de este proyecto, la creación de la base de datos ClientesSeguros se pudo diseñar un sistema para la gestión de usuarios, pólizas, aseguradoras, tipos de seguros, siniestros y documentación asociada. A través de la implementación de tablas, vistas, funciones, procedimientos almacenados, transacciones y triggers. También se logró un esquema que no solo garantiza la integridad de los datos, sino que también facilita las consultas, el control de vencimientos y el registro de siniestros. De esta manera, la base de datos ayuda a integrar herramientas prácticas optimizando la administración de clientes y mejoran la eficiencia en los procesos de gestión de seguros.

