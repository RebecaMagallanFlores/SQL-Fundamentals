###INNER JOIN
#Queremos observar la cantidad $$ de producto que se llevó cada cliente 
select
o.id_cliente,
c.nombre_cliente,
p.nombre_producto,
d.cantidad,
d.precio_unitario,
sum(d.cantidad*d.precio_unitario) as total_orden
from clase3.ordenes o
inner join clase3.clientes c on o.id_cliente= c.id_clientes 
inner join clase3.detalles d on o.id_orden = d.id_orden
inner join clase3.productos p on d.id_producto = p.id_producto
group by d.id_producto 
order by d.cantidad desc ;
###Total de compras por clientes####
select 
c.nombre_cliente,
sum(o.total) as total_compras
from clase3.clientes c
inner join clase3.ordenes o  on c.id_clientes= o.id_cliente 
group by c.nombre_cliente;

####Total vendido por producto#####
select
p.nombre_producto,
sum(d.cantidad*d.precio_unitario) as total_vendido
from clase3.productos p
inner join clase3.detalles d on p.id_producto=d.id_producto 
group by d.id_producto;

###Clientes que han comprado más de 500
select
c.nombre_cliente,
sum(o.total)as total_compras
from clase3.clientes c
inner join clase3.ordenes o on c.id_clientes= o.id_cliente
group by c.nombre_cliente
having (total_compras>500);

###left join####
#Mostrar todas las ordenes y productos vendidos, incluyendo aquellas órdenes que no tienen productos asociados
select
o.id_cliente,
c.nombre_cliente,
p.nombre_producto,
d.cantidad,
(d.cantidad * d.precio_unitario) as total
from clase3.ordenes o 
left join clase3.clientes c on o.id_cliente= c.id_clientes
left join clase3.detalles d on d.id_orden = o.id_orden 
left join clase3.productos p on d.id_producto = p.id_producto;
##Quiero ver todos los clientes que no me han comprado
select
c.nombre_cliente,
sum(o.total) as Total
from clase3.clientes c
left join clase3.ordenes o on c.id_clientes = o.id_cliente
group by c.nombre_cliente ;

## Todos los productos y cuantos se han vendido
select
p.nombre_producto,
sum(d.cantidad ) as total_vendido
from clase3.productos p 
left join clase3.detalles d on d.id_producto= p.id_producto
group by p.nombre_producto;

####Quiero saber los productos que nunca se han vendido
select
p.nombre_producto,
(d.id_producto*d.cantidad ) as total_producto
from clase3.productos p
left join clase3.detalles d on p.id_producto = d.id_producto 
where d.id_detalle is null;

###Right Join
#Mostrar todos los productos y las órdenes asociadas, incluyendo los productos que no han vendido
select 
p.nombre_producto,
c.nombre_cliente,
o.id_orden,
d.cantidad
from clase3.productos p 
right join clase3.detalles d on p.id_producto = d.id_producto 
right join clase3.ordenes o on d.id_orden = o.id_orden 
right join clase3.clientes c on o.id_cliente = c.id_clientes;

###Todas las órdenes y sus clientes
select 
o.id_orden,
c.nombre_cliente,
o.total
from clase3.clientes c 
right join clase3.ordenes o on c.id_clientes= o.id_cliente;

### Ordenes sin cliente asociados
select 
o.id_orden
from clase3.clientes c 
right join clase3.ordenes o on c.id_clientes= o.id_cliente
where c.id_clientes is null;

####Todos los detalles con su producto

select 
p.nombre_producto,
d.cantidad 
from clase3.productos p 
right join clase3.detalles d on d.id_producto = p.id_producto;


### Detalles que no tienen productos válidos
select 
d.id_detalle 
from clase3.productos p 
right join clase3.detalles d on d.id_producto = p.id_producto
where d.id_detalle is null;


##Mostrar todos los registros de productos y órdenes, incluso si no hay una coincidencia en detalles.
select 
p.nombre_producto,
d.cantidad,
d.precio_unitario,
o.id_orden,
c.nombre_cliente
from clase3.productos p 
full join clase3.detalles d on d.id_producto  = p.id_producto
full join clase3.ordenes o on d.id_orden = o.id_orden
full join clase3.clientes c on o.id_cliente = c.id_clientes 
## Integrando left join y right join para semejar un full join en my SQL
select 
p.nombre_producto,
d.cantidad,
d.precio_unitario,
o.id_orden,
c.nombre_cliente
from clase3.productos p 
left join clase3.detalles d on d.id_producto  = p.id_producto
left join clase3.ordenes o on d.id_orden = o.id_orden
left join clase3.clientes c on o.id_cliente = c.id_clientes 

union

select 
p.nombre_producto,
d.cantidad,
d.precio_unitario,
o.id_orden,
c.nombre_cliente
from clase3.productos p 
right join clase3.detalles d on d.id_producto  = p.id_producto
right join clase3.ordenes o on d.id_orden = o.id_orden
right join clase3.clientes c on o.id_cliente = c.id_clientes;




