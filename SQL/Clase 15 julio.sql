#llamar a cada una de nuestras tablas
select * from clase3.ordenes o;
select * from clase3.detalles d;
select * from clase3.clientes c;
select * from clase3.productos p;


#mandar llamar tabla clientes con su columna nombre-cliente y teléfono-cliente

select c.nombre_cliente, c.telefono_cliente from clase3.clientes c;
# Mandar llamar tabla productos con nombre_producto y precio
select p.nombre_producto, p.precio from clase3.productos p;  

#De la tabla productos, vamos a filtrar todos los productos que sean mayor a 500
#uso de where
select p.precio,p.nombre_producto 
from clase3.productos p  
where p.precio >500;

#De la tabla de productos, vamos a filtrar todos los productos que sean igual a 120
select p.nombre_producto, p.precio 
from clase3.productos p 
where p.precio  >= 120;
#De la tabla de productos, vamos a filtrar todos los productos que sean !120

select * from clase3.productos p 
where p.precio <>120;

#Filtrar clientes cuyo nombre sea Juan y tenga un correo que contenga gmail, debe cumplir ambas condiciones
select * 
from clase3.clientes c 
where c.nombre_cliente like '%juan%'and c.email_cliente like '%gmail%';


#Filtrar los productos cuyo precio sea mayor a 50 o el stock sea inferior a 10
select * from clase3.productos p 
where p.precio >50 or p.stock <10;

#Filtrar los productos cuyo precio sea igual a 40 o el stock sea superior a 10 y menor a 60
select * from clase3.productos p 
where p.precio =40 or p.stock >10 and p.stock <60;
#Llamar la tabla de clientes, pero negando el cliente id 4
select * from clase3.clientes c
where not c.id_clientes=4;
#not y and
#Tabla clientes negar el cliente ID4 y ID5
select * from clase3.clientes c 
where not c.id_clientes=4 and not c.id_clientes=6;
#Llamar tabla clientes y ver id 12,1,8,16,18
select*from clase3.clientes c 
where c.id_clientes in(12,1,8,16,18);

#where con between
#llamar cliente, id cliente entre 4 y 10
select * from clase3.clientes c 
where c.id_clientes between 4 and 10;

#De mi tabla de clientes todos los nombres que empiezan con letra m
select*from clase3.clientes c 
where c.nombre_cliente like ('m%');

#Uso guión bajo ___
select*from clase3.clientes c 
where c.nombre_cliente like ('__________');

#Ascendente y descendente 
#limit
select * from clase3.productos p
limit 10;
#ordenar ascendente y descendente fechas de ordenes
select * from clase3.ordenes o 
order by o.fecha_orden asc;

select * from clase3.ordenes o
order by o.fecha_orden desc;

#count, sum, avg, min, max, group by and having
select count(*) as totalproductos
from clase3.productos p;
#sum sumar total de ordenes
select sum(o.total ) as total_ordenes
from clase3.ordenes o;
#avg
select avg(o.total ) as promedio_ordenes
from clase3.ordenes o;
#min
select 
min(p.precio) as min_precio,
max(p.precio) as precio_maximo
from clase3.productos p;
#group by, quiero mostrar el total de ventar por cada cliente
select 
sum(o.total) as total_ventas
from clase3.ordenes o 
group by o.id_cliente;
#total stock por producto y el nombre del producto
select
p.nombre_producto,
sum(p.stock) as total_stock
from clase3.productos p
group by p.nombre_producto;

#having: filtrar las ventas mayores a 200 para cada cliente
select
o.id_cliente,
sum(o.total) as total_ventas
from clase3.ordenes o 
group by o.id_cliente 
having total_ventas >200;

#quiero saber el total vendido por producto (detalles)
select 
sum(d.cantidad*d.precio_unitario) as total_vendido
from clase3.detalles d 
group by d.id_producto




