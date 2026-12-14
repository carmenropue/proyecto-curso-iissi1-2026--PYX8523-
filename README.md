# Título Proyecto

## Miembros del grupo L5-AM-4 

1. Rodríguez Puente, Carmen
2. Alfonso Ramos, Juan
3. Pacheco Espejo, Carlos
4. Martín Morano, Jesús

## 1. Introducción al problema

- Una empresa de clínicas veterinarias, atiende a miles de clientes en diferentes clínicas al mes, tiene dificultades para la gestión de los datos de los usuarios y empleados debido a que todo este proceso es realizado en papel y no pueden compartir estos mismos entre las diferentes clínicas, lo cual genera problema en el tratamiento de distintos animales si sus dueños se mudan o acuden a un tratamiento en alguna clínica distinta a la habitual por cualquier motivo. Además, llevar las cuentas de los productos totales vendidos y llevar un registro sobre las diferentes muestras que son enviadas a los diferentes laboratorios y sus resultados es un problema que está generando muchos gastos de gestión.


Con la introducción de la base de datos, buscamos agilizar el proceso de búsqueda de datos puesto que esto facilitaría en una amplia medida la eficiencia a la hora de trabajar con distintos clientes al mismo tiempo. A su vez pretendemos reducir los gastos de gestión de las resoluciones de pruebas de los laboratorios al mismo tiempo que guardamos un historial que contenga toda la información del cliente y sus mascotas.

[![Vista previa de la documentación](./preview-pdf.png)](./JJCC1.pdf)

![Gráficas de las clinicas](./graficos_veterinaria.jpeg)

## 2. Glosario de términos

- **Microchip**: Dispositivo de identificación por radiofrecuencia, del tamaño de un grano de arroz, insertado en la piel de la mascota.Identificador único que se implanta a la mascota, fundamental para su registro.
- **Gestor de Muestras**: Persona responsable de llevar el registro de las pruebas de laboratorio resueltas, incluyendo sus fechas de emisión y resolución para cada mascota.
- **Prueba**: Referido a un análisis de una muestra obtenida de la mascota, a la que luego se le da una resolución en función del tipo.
- **Muestra**: Parte o detalle obtenida de la mascota que varía en función del tipo de la prueba que se quiera realizar.
- **Resolución**: Resultado obtenido de una prueba concreta sobre la que los veterinarios diagnostican y tratan el problema

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestionar las resoluciones de las muestra
  Como gestor de muestras de las clínicas, quiero llevar un registro de las pruebas resueltas, con sus respectivas fechas de emisión y resolución,de cada mascota perteneciente a un cliente.
  
#### R.G.02. Gestionar los trabajadores de cada clínica
  Como Director de la empresa, quiero poder llevar el recuento de que trabajadores forman parte de qué clínica, así como poder ver qué tiempo lleva trabajando y su salario.
  
#### R.G.03. Gestionar horarios laborales
  Como gerente de las diferentes clínicas, quiero poder hacer un horario de mis trabajadores y posibles veterinarios de guardia, para que las clínicas siempre estén bien atendidas.

#### R.G.04. Gestión de datos del cliente
  Como recepcionista de la clínica, quiero poder acceder a los datos de los clientes rápidamente, para mejorar la eficiencia de la clínica.

#### R.G.05. Gestionar las visitas a otras clínicas
  Como cliente, quiero que la clínica tenga la información de mi mascota aunque yo haya ido anteriormente a otra clínica del mismo grupo, para que traten a mi mascota con toda la información posible.

### 3.2. Usuarios del sistema
- Este sistema pretende ser utilizado por:
    - **Veterinario**:Encargado de analizar, tratar a las mascotas y notificar sobre sus pruebas y resoluciones de las mismas
    - **Recepcionista**:Encargado de tomar los primeros datos a los clientes y gestionar próximas citas.
    - **Director General**:Se encarga de dar de alta a trabajadores, gestionar sus salarios y de posicionar al personal en la clínica correspondiente.
    - **Cliente**:Interesado en saber todo tipo de datos sobre sus mascotas,su cuidado, próximas citas y vacunación.
    - **Gestor de muestras**: Persona responsable de llevar el registro de las pruebas de laboratorio resueltas, incluyendo sus fechas de emisión y resolución para cada mascota.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales
  #### R.F.01.**Modificación lista de citas**:
  Como recepcionista de la clínica quiero poder eliminar de la lista de citas las consultas ya realizadas y poder añadir nuevas citas.
  
  #### R.F.02.**Modificación de lista de trabajadores**:
  Como Director de la empresa, quiero poder modificar  el salario y centro de los trabajadores (recepcionista,gestor de muestras y veterinario).

  #### R.F.03.**Gestión de vacunación de la Mascota**:
  Como veterinario de la clínica, quiero poder registrar una nueva vacuna pendiente en la ficha de una mascota y actualizar su estado a suministrada una vez aplicada.

  #### R.F.04.**Gasto en salario por clínicas**:
  Como director general quiero poder consultar el gasto total mensual en salarios de los trabajadores (recepcionistas y veterinarios) asignados a una clínica concreta, indicando el nombre de la clínica, para controlar los costes de personal de cada centro.

  #### R.F.05.**Modificar los datos de las pruebas**:
  Como gestor de muestras quiero tener la posibilidad de acceder a los datos de las pruebas que realicemos y poder modificar los mismos añadiendo los datos de las pruebas analizadas en última instancia.

  #### R.F.06.**Pruebas pendientes**:
  Como gestor de muestras quiero consultar todas las pruebas pendientes de analizar, mostrando el nombre de la mascota, el cliente al que pertenece y el veterinario que solicitó el análisis.

  #### R.F.07.**Citas del día**:
  Como recepcionista quiero saber el nombre del cliente y el nombre de la mascota de todas las citas gestionadas para hoy.

  #### R.F.08.**Consultar número de visitas**:
  Como director general quiero ver el número total de visitas en los últimos 3 meses de cada cliente.

  #### R.F.09.**Mes con más citas**:
  Como director general quiero ver cuál es el mes con más citas en un año específico.

  #### R.F.10.**Veterinario con más consultas**:
  Como director general quiero saber qué veterinario ha atendido más mascotas durante los últimos 3 meses, mostrando su nombre y el número total de consultas realizadas.
  #### R.F.11. **Salario medio de los recepcionistas**
  Como director general quiero saber el salario medio de mis recepcionistas que tengo contratado en todas las clinicas de la empresa para poder llevar las cuentas y los recortes
  #### R.F.12. **Vacunas pendientes de una mascota**
  Como veterinario o cliente quiero saber cuantas vacunas pendientes tiene una mascota en concreto, para comprobar rápidamente si está o no al día con su calendario de vacunacion


#### 4.1.1. Requisitos de información

#### R.I.01. Información sobre los ususarios

Se podrá acceder a la siguiente información de los usuarios:

- Fecha de nacimiento
- Nombre 
- DNI
- Teléfono
- Correo electrónico
- Dirección postal
- Historial de citas
- Siguiente cita
- Cantidad de mascotas


#### R.I.02. Información sobre las mascotas

Se podrá acceder a la siguiente información sobre las mascotas:

- Fecha de nacimiento
- Nombre de la mascota
- Historial de citas
- Historial de vacunación
- Fecha de próxima revisión
- Enfermedades/problemas
- Historial de Pruebas
- Número del microchip
- Peso
- Tamaño
- Raza
- Sexo
- Alergias
- Por cada enfermedad o problema:
  - Medicación necesaria
  - Tiempo que tardó en pasarlo o en su defecto si sigue pasandolo

 
#### R.I.03. Información sobre cada clínica

Sobre las clínicas se podrá acceder a la siguiente información:

- Nombre 
- Veterinarios 
- Localización

 
#### R.I.04. Información sobre los veterinarios

Sobre los veterinarios podremos acceder a la siguiente información:

- Salario
- Nombre del veterinario
- DNI
- Fecha de nacimiento
- Numero de telefono
- Correo electrónico
- Número de mascotas atendidas al mes
- Citas de la semana
- Centro de trabajo

 
#### R.I.05. Información sobre el gestor de pruebas

Se podrá acceder a la siguiente información sobre el gestor de pruebas:

- Nombre
- DNI
- Fecha de nacimiento
- Numero de telefono
- Correo electrónico
- Salario
- Pruebas realizadas


#### R.I.06. Información sobre las pruebas
Sobre las pruebas realizadas a las mascotas podremos acceder a la siguiente información:

- Estado
- ID de la prueba
- Tipo
- Fecha de emisión
- Fecha de resolución
- Resultado
- Mascota sobre la que se realiza


#### R.I.07. Información sobre el director general

Sobre el director general podremos acceder a la siguiente información:

- Nombre
- Edad
- Télefono 
- Correo electrónico
- Centros supervisados


#### R.I.08. Información sobre las citas

Sobre las citas se podrá acceder a la siguiente información:

- Fecha
- Duración
- Estado
- Cliente atendido
- Veterinario


#### R.I.09. Información sobre las vacunas

Sobre las vacunas se podrá acceder a lo siguiente:

- Nombre
- Fecha de la vacuna
- Mascota vacunada
- Estado
- Fecha próxima vacuna (si necesaria)


#### 4.1.2. Reglas de negocio
#### R.N.01. No emitir resultados de pruebas anteriores a su emisión

Un gestor de pruebas solo puede emitir el resultado de una prueba si la fecha de resolución es posterior a la fecha de emisión.

#### R.N.02. No solapar citas clínicas

Como recepcionista quiero que sea imposible que dos clientes coincidan con una cita para el mismo veterinario a la misma hora.

#### R.N.03. No deben haber dos mascotas con el mismo chip

Como veterinario es importante que cada mascota se registre con un chip que sea único y no se repita.

#### R.N.04. Asignación correcta de clínica

Como recepcionista quiero que una cita solo pueda registrarse en una clínica concreta si el veterinario que le va a atender trabaja o realiza visitas en esa misma clínica.

#### R.N.05. Dos muestras no pueden tener el mismo ID que las identifique

Como gestor de muestras quiero que cada muestra tenga un ID independiente y que este no pueda repetirse para ninguna otra muestra.

#### R.N.06. Un veterinario no puede tener más de 8 citas en un día**

Como veterinario quiero tener tiempo suficiente para atender a todos los pacientes correctamente.

#### R.N.07. Un veterinario solo puede atender en una clínica por día**

Como gerente de las clínicas quiero que todas las citas de un veterinario en un mismo día natural se realicen en una única clínica, para organizar bien los turnos y evitar desplazamientos entre centros durante la jornada.

**Pruebas de aceptación**
- Descripción de la primera comprobación a realizar:
    - Se crea un cliente con un pago pendiente
    - Intentar eliminar un cliente con un pago pendiente, momento en el que debería saltar un error
    - Cree un cliente con todo pagado
    - Eliminarlo y revisar que el primer cliente debe seguir apareciendo en la lista de clientes pues no se puede eliminar y el segundo debe haber desaparecido

- Descripción de la segunda comprobación a realizar:
    - Se crean dos clientes distintos
    - Se pide una cita con un cliente en una clínica y a una hora específicas
    - Con el otro cliente se intenta pedir cita en la misma clínica y a la misma hora que el primer cliente
    - El segundo cliente recibe un aviso de que esa cita ya está cogida

- Descripción de la tercera comprobación a realizar:
    - Se añade una mascota al sistema
    - Se le adjunta un chip a su ficha técnica
    - Se intenta adjuntar otra mascota con el mismo chip y recibimos un error que nos impide hacerlo

- Descripción de la cuarta comprobación a realizar:
    - Se añade un veterinario a nuestra base de datos
    - Dentro de los datos del veterinario se añade su clínica
    - Se hace el intento de añadir otra clínica sin borrar la anterior y recibimos un error

- Descripción de la quinta comprobación a realizar:
    - Se crea una muestra con un ID único
    - Se crea una segunda muestra y se le intenta asignar el mismo ID que la primera muestra.
    - Se recibe un error porque ese ID ya está asignado a una muestra.

- Descripción de la sexta comprobación a realizar:
    - Se añade un veterinario asignado a una clínica y se registra un cliente con una mascota.
    - Se crean 8 citas para ese veterinario en un mismo día, sin que coincidan en horario.
    - Se intenta crear una novena cita para ese veterinario el mismo día.
    - Se recibe un error porque el veterinario ya tiene 8 citas ese día.

- Descripción de la séptima comprobación a realizar:
    - Se añade un veterinario que realiza visitas en dos clínicas distintas (clínica A y clínica B).
    - Se crea una cita para ese veterinario en la clínica A un día concreto.
    - Se intenta crear otra cita para ese mismo veterinario, ese mismo día, en la clínica B.
    - Se recibe un error porque el veterinario ya tiene una cita ese día en otra clínica.

### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Control de acceso**

Como director de las clínicas,
quiero que el sistema esté dividido en diferentes secciones para que solo las personas con autorización puedan acceder a los datos confidenciales de cada cliente,
para cumplir con la Ley de Protección de Datos

**R.N.F. 02. Disponibilidad garantizada**

Como recepcionista de la clínica,
quiero poder acceder a los datos de los clientes y de sus mascotas en todo momento,
para que mi trabajo sea más eficiente.

**R.N.F. 03. Tiempo de respuesta**

Como recepcionista, quiero que el acceso a los datos de los clientes y sus mascotas se realice de forma rápida y con tiempos de respuesta mínimos, para poder agilizar la búsqueda de información y mejorar la eficiencia al atender a múltiples clientes de forma simultánea. 


-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

- con restricciones.
  
  ![Vista previa de la documentación](./DIAGRAMA_VETERINARIA.drawio.svg).

### 5.2. Escenarios de prueba
#### 1. Atención de cita médica
El cliente "Carlos" acude a la clinica "clinicaNervion" para que atiendan a su mascota "Tony" en una cita ("cita102"). La veterinaria "Carmen" atiende la consulta, se le administra una vacuna "vacRabia" y se ordena un analisis de sangre "PruebaSangre". Cuyo estado es "Recibido" y llega a ser analizada por la gestora de pruebas "gestoraElene".
  ![Vista previa de la documentación](./EJEMPLO_1.drawio.svg).

#### 2. Consulta de prueba
El gestor de pruebas "Jesús" consulta la prueba "PR-001", correspondiente a una radiografía de la mascota "Kira". El resultado de la prueba fue emitida el "11 de noviembre de 2026" y ha sido catalogada como "Luxación". El cliente solicita una nueva cita para el 13 de diciembre de 2026 para ser analizada por el veterinario "Juan".
  ![Vista previa de la documentación](./EJEMPLO_2.drawio.svg).

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.
  
|       | Cliente  | Empleado  | Clinica  | Mascota  | Cita | Prueba| Vacuna |Dir. Gen.|Pide|Tiene|Analiza|Solicita|Atiende|Visita|Trabaja|Gestiona|seHaceA|seRealizaEn|Padece|esInyectadaA|acudeA|
|:------|:---------|:----------|:---------|:---------|:-----|:------|:-------|:--------|:------|:------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|
| RI-1  | X        | X         |          |          |      |       |        |         | X      | X      |        |        |        |        |        |        |        |        |        |        |        |
| RI-2  |          |           |          | X        |      |       | X      |         |       |       |        |        |        |        |        |        |        |        | X       |        | X       |
| RI-3  |          |           | X        |          |      |       |        |         |       |       |        |        |        | X       |        |        |        |        |        |        |        |
| RI-4  |          | X         | X        |          |      |       |        |         |       |       |        |        | X       | X       |        |        |        |        |        |        |        |
| RI-5  |          | X         |          |          |      | X     |        |         |       |       | X       |        |        |        |        |        |        |        |        |        |        |
| RI-6  |          |           |          | X        |      | X     |        |         |       |       |        |        |        |        |        |        | X       |        |        |        |        |
| RI-7  |          | X         | X        |          |      |       |        |         |       |       |        |        |        |        |        | X       |        |        |        |        |        |
| RI-8  | X        | X         |          |          | X    |       |        |         | X      |       |        |        | X       |        |        |        |        |        |        |        |        |
| RI-9  |          |           |          | X        |      |       | X      |         |       |       |        |        |        |        |        |        |        |        |        | X       |        |


|       | Cliente  | Empleado  | Clinica  | Mascota  | Cita | Prueba| Vacuna |Dir. Gen.|Pide|Tiene|Analiza|Solicita|Atiende|Visita|Trabaja|Gestiona|seHaceA|seRealizaEn|Padece|esInyectadaA|acudeA|
|:------|:---------|:----------|:---------|:---------|:-----|:------|:-------|:--------|:------|:------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|
| RN-1  | X        |           |          |          | X    |       |        |         |       |       | X       |        |        |        |        |        |        |        |        |        |        |
| RN-2  | X        |           |          |          | X    |       |        |         | X      |       |        |        | X       |        |        |        |        |        |        |        |        |
| RN-3  |          |           |          | X        |      |       |        |         |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RN-4  |          | X         | X        |          |      |       |        |         |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RN-5  |          |           |          |          |      | X     |        |         |       |       |        |        |        |        |        |        |        |        |        |        |        |


|       | Cliente  | Empleado  | Clinica  | Mascota  | Cita | Prueba| Vacuna |Dir. Gen.|Pide|Tiene|Analiza|Solicita|Atiende|Visita|Trabaja|Gestiona|seHaceA|seRealizaEn|Padece|esInyectadaA|acudeA|
|:------|:---------|:----------|:---------|:---------|:-----|:------|:-------|:--------|:------|:------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|
| RF-1  | X        | X         |          |          |X     |       |        |         |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RF-2  |          | X         |          |          |      |       |        | X       |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RF-3  | X        | X         |          | X        | X    |       |        |         |       |       |        |        |        |        |        |        |        |        |        |        | X       |
| RF-4  |          |           | X        |          |      |       |        | X       |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RF-5  |          | X         |          |          |      | X     |        |         |       |       | X       |        |        |        |        |        |        |        |        |        |        |
| RF-6  | X        | X         |          | X        |      | X     |        |         |       | X      |        | X       |        |        |        |        | X       |        |        |        |        |
| RF-7  | X        | X         |          | X        | X    |       |        |         | X      |       |        |        |        |        |        |        |        |        |        |        | X       |
| RF-8  | X        |           |          |          | X    |       |        | X       |       |       |        |        |        |        |        |        |        |        |        |        | X       |
| RF-9  |         |           |          |          | X    |       |        | X       |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RF-10 |          | X         |          |          | X    |       |        | X       |       |       |        |        | X       |        |        |        |        |        |        |        | X       |
| RF-11 |        | X      | X      |        |        |        |        | X       |      |      |        |       |        |    | X |   |   |   |   |   |   |
| RF-12 | X | X |   | X |   |   | X |   |   |   |   |   |   |   |   |   |   |   |   | X |   |

|       | Cliente  | Empleado  | Clinica  | Mascota  | Cita | Prueba| Vacuna |Dir. Gen.|Pide|Tiene|Analiza|Solicita|Atiende|Visita|Trabaja|Gestiona|seHaceA|seRealizaEn|Padece|esInyectadaA|acudeA|
|:------|:---------|:----------|:---------|:---------|:-----|:------|:-------|:--------|:------|:------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|:-------|
| RnF-1 | X        |           |          |          |      |       |        | X       |       |       |        |        |        |        |        |        |        |        |        |        |        |
| RnF-2 | X        | X         |          | X        |      |       |        |         |       | X      |        |        |        |        |        |        |        |        |        |        |        |
| RnF-3 | X        | X         |          | X        | X    |       |        |         |       |       |        |        |        |        |        |        |        |        |        |        |        |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.


+ Usuarios(usuarioId, dni, nombre, fechaNacimiento, correoElectronico, telefono)

    PK(usuarioId)

    AK(dni)

+ Clientes(clienteId, direccionPostal)

    PK(clienteId)
    
    FK(usuarioId)/Usuarios

+ Gestores_Pruebas(gestorPruebasId, salario)

    PK(gestorPruebasId)
    
    FK(usuarioId)/Usuarios

+ Veterinarios(veterinarioId, salario)

    PK(veterinarioId)

    FK(usuarioId)/Usuarios

+ Recepcionistas(recepcionistaId, salario)

    PK(recepcionistaId)

    FK(usuarioId)/Usuarios

    FK(clinicaId)/Clinicas
      
+ Director_General(directorGeneralId, salario)

    PK(directorGeneralId)

    FK(usuarioId)/Usuarios

+ Pruebas(pruebaId, tipo, estadoPrueba, fechaEmision, fechaResolucion, resultado)

    PK(pruebaId)

    FK(gestorPruebasId)/Gestores_Pruebas

    FK(veterinarioId)/Veterinarios

    FK(mascotaId)/Mascotas

+ Mascotas(mascotaId, numeroMicrochip, especie, fechaNacimiento, nombre, peso, raza, sexo)

    PK(mascotaId)

    AK(numeroMicrochip)

    FK(clienteId)/Clientes

+ Enfermedades(enfermedadId, descripcion, duracion, medicacion)

    PK(enfermedadId)

    FK(mascotaId)/Mascotas

    AK(mascotaId, descripcion)

+ Vacunas(vacunaId, nombre, fecha, estadoVacuna)
         
    PK(vacunaId)
    
    FK(mascotaId)/Mascotas

+ Citas(citaId, fechaCita, duracion, estado)
          
    PK(citaId)
    
    FK(clienteId)/Clientes
    
    FK(veterinarioId)/Veterinarios
    
    FK(mascotaId)/Mascotas
    
    FK(clinicaId)/Clinicas

+ Clinicas(clinicaId, nombre, localizacion)
          
    PK(clinicaId)
    
    AK(nombre)
   
    FK(directorGeneralId)/Director_General

+ VeterinariosClinicas(veterinarioClinicaId, veterinarioId, clinicaId)
   
    PK(VeterinarioClinicaId)
   
    FK(veterinarioId)/Veterinarios
   
    FK(clinicaId)/Clinicas
   
    AK(veterinarioId, clinicaId)




### 7.1.  Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual existe una jerarquía, la herencia de Usuario, con las subclases Cliente, Gestor de pruebas, Veterinario, Recepcionista y Director general. La estrategi elegida es una relación por cada clase. En este caso, cada subclase tiene un identificador propio como clave primaria y una clave foránea usuarioId hacia Usuarios. Se ha elegido esta estrategia porque cada subclase tiene asociaciones distintas, los datos comunes se definen solo una vez y prevenimos muchos valores nulos.

### 8. Matriz de trazabilidad MC/SQL

Relaciona los elementos del modelo conceptual (entidades, asociaciones) y las reglas de negocio con los elementos del modelo tecnológico (tablas, triggers y constraints declarativas).

| | Cliente | Empleado | Clinica | Mascota | Cita | Prueba | Vacuna | Dir. Gen. | Pide | Tiene | Analiza | Solicita | Atiende | Visita | Trabaja | Gestiona | seRealizaEn | Padece | esInyectadaA | acudeA | RN-1 | RN-2 | RN-3 | RN-4 | RN-5 | RN-6 | RN-7 |
|:--|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| TABLA-1 Usuarios | X | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-2 Clientes | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-3 Gestores_Pruebas |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-4 Veterinarios |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-5 Director_General |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-6 Clinicas |  |  | X |  |  |  |  | X |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-7 Recepcionistas |  | X | X |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |
| TABLA-8 Mascotas | X |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |
| TABLA-9 Pruebas |  | X |  | X |  | X |  |  |  |  | X | X |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |
| TABLA-10 Enfermedades |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |
| TABLA-11 Vacunas |  |  |  | X |  |  | X |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |
| TABLA-12 Citas | X | X | X | X | X |  |  |  | X |  |  |  | X |  |  |  | X |  |  | X |  |  |  |  |  |  |  |
| TABLA-13 VeterinariosClinicas |  | X | X |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |
| TRIG-1 (RN-01) |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |
| TRIG-2 (RN-02) |  | X |  |  | X |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  | X |  |  |  |  |  |
| TRIG-3 (RN-04) |  | X | X |  | X |  |  |  |  |  |  |  | X | X |  |  | X |  |  |  |  |  |  | X |  |  |  |
| TRIG-4 (RN-06) |  | X |  |  | X |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  | X |  |
| TRIG-5 (RN-07) |  | X | X |  | X |  |  |  |  |  |  |  | X |  |  |  | X |  |  |  |  |  |  |  |  |  | X |
| CONST-1 UNIQUE microchip (RN-03) |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |
| CONST-2 PK pruebaId (RN-05) |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |
| CONST-3 UNIQUE dni | X | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-4 CHECK salario >= 0 |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-5 CHECK peso > 0 |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-6 CHECK duracion > 0 (cita) |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-7 UNIQUE nombre clínica |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-8 UNIQUE (veterinarioId, clinicaId) |  | X | X |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |
| CONST-9 UNIQUE (mascotaId, descripcion) |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |
| CONST-10 CHECK duracion > 0 (enfermedad) |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |



-- fin entregable 3 --

## Referencias


