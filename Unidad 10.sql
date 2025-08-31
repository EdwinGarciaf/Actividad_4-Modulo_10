drop table bricks cascade constraints;
create table bricks (
  colour      varchar2(10),
  shape       varchar2(10),
  quantity    integer,
  unit_weight integer
);

insert into bricks values ( 'red', 'cylinder', 1, 13 );
insert into bricks values ( 'blue', 'cube', 51, 8 );
insert into bricks values ( 'green', 'cube', 600, 8 );
insert into bricks values ( 'red', 'cube', 1, 13 );

commit;

/* 2. Declarar una actualización */

/* El ejemplo muestra que establece una tabla de 60 filas */

update bricks
set    quantity = 25 unit_weight = 10;

select * from bricks;

/* Ejercicio 3 - Try it */

/* Completa el código para que 'unit_weight' sea en todas las filas de 21 */

update bricks
set    UNIT_WEIGHT = 21;

select unit_weight from bricks;

/* 4. Filtrado de actualizaciones */

/* Esta actualización cambia la cantidad a 1,422 para todas las filas con color rojo */

update bricks
set    quantity = 1422
where  colour = 'red';

select * from bricks;

/* Actualización solo a cubos rojos */

update bricks
set    quantity = 500
where  colour = 'red' and shape = 'cube';

select * from bricks;

/* Ejercicio 5 - Try it! */

/* Complete la actualización a continuación para establecer el unit_weight de todas las filas que almacenan el cubo de forma en 5 */

update bricks
set    UNIT_WEIGHT = 5
where  shape = 'cube';

select shape, unit_weight
from   bricks;

/* 6.Transacciones */

/* Una transacción es la unidad de trabajo más pequeña que mantiene la base de datos en un estado consistente */

/* Una transacción finaliza al confirmar o revertir (a la confirmación anterior).*/
/* Esto puede suceder si colocas una confirmación entre las actualizaciones, como en este código */

update bricks
set    quantity = quantity - 10
where  colour = 'green'
and    shape = 'cube';

commit;

update bricks
set    quantity = quantity + 10
where  colour = 'blue'
and    shape = 'cube';

commit;

select * from bricks;

/* Si la actualización de las filas azules falla por alguna razón, significa que se eliminaron diez cubos verdes, pero no se agregaron diez azules.*/
/* Para evitar este problema, mueva la confirmación al final: */


update bricks
set    quantity = quantity - 10
where  colour = 'green'
and    shape = 'cube';

update bricks
set    quantity = quantity + 10
where  colour = 'blue'
and    shape = 'cube';

commit;

select * from bricks;

/* 7. Deadlocks o Punto muerto */

/* Sucede cuando se hacen 2 o más transacciones en la misma tabla */

/* Ejemplo de un deadlock */

update bricks
set    quantity = 60;

declare
  pragma autonomous_transaction;
begin
  update bricks
  set    unit_weight = 55;

  commit;
end;
/

select * from bricks;

rollback;

/* 8. Select for update */

/* Sirve para retirar el deadlock que exista en el código */

select * from bricks
where  colour in ( 'red', 'blue' )
for    update;

update bricks
set    quantity = 1001
where  colour = 'red';

update bricks
set    quantity = 1722
where  colour = 'blue';

commit;

/* 9. Actualizaciones perdidas */

/* Se produce una actualización perdida cuando dos personas modifican la misma fila y una sobrescribe los cambios de la otra. */

/* Parte final - Bloqueo Optimista */

alter table bricks add ( version_number integer default 1 );

select * from bricks;

/* Se agrega un número de versiones */

update bricks
set    quantity = 1002,
       unit_weight = 14,
       version_number = version_number + 1
where  colour = 'red'
and    shape  = 'cylinder'
and    version_number = 2;

select *
from   bricks
where  colour = 'red'
and    shape  = 'cylinder';