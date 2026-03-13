

-- creación de usuarios
create table usuarios(
user_id serial primary key,
nombre varchar(60) not null,
email varchar(35) not null,
contrasena varchar(60) not null,
saldo numeric(10, 2) default 0
);

-- creación de moneda
create table monedas(
currency_id int primary key,
currency_name varchar(35),
currency_symbol varchar (15)
);

-- creación de transacción,
create table transacciones(
transaction_id serial primary key,
sender_user_id int,
receiver_user_id int,
currency_id int,
importe numeric(10,2),
transaction_date date,
foreign key (sender_user_id) references usuarios (user_id),
foreign key (receiver_user_id) references usuarios (user_id),
foreign key (currency_id) references monedas (currency_id)
);

-- datos usuarios
insert into usuarios (nombre, email, contrasena, saldo) values
('Juan Pérez', 'juan.perez@email.cl', 'clave123', 15000),
('María González', 'maria.gonzalez@email.cl', 'clave123', 20000),
('Pedro Soto', 'pedro.soto@email.cl', 'clave123', 12000),
('Ana Muñoz', 'ana.munoz@email.cl', 'clave123', 18000),
('Luis Rojas', 'luis.rojas@email.cl', 'clave123', 25000),
('Carolina Díaz', 'carolina.diaz@email.cl', 'clave123', 30000),
('Jorge Contreras', 'jorge.contreras@email.cl', 'clave123', 22000),
('Claudia Morales', 'claudia.morales@email.cl', 'clave123', 27000),
('Ricardo Silva', 'ricardo.silva@email.cl', 'clave123', 35000),
('Patricia Torres', 'patricia.torres@email.cl', 'clave123', 40000),
('Fernando Castillo', 'fernando.castillo@email.cl', 'clave123', 17000),
('Daniela Fuentes', 'daniela.fuentes@email.cl', 'clave123', 21000),
('Mauricio Vargas', 'mauricio.vargas@email.cl', 'clave123', 26000),
('Verónica Herrera', 'veronica.herrera@email.cl', 'clave123', 19000),
('Cristian Araya', 'cristian.araya@email.cl', 'clave123', 23000);

select * from usuarios;

-- datos monedas
insert into monedas (currency_id, currency_name, currency_symbol) values
(1, 'Peso chileno', 'CLP'),
(2, 'Dólar estadounidense', 'USD'),
(3, 'Euro', 'EUR');

select * from monedas;

-- datos de transacciones
insert into transacciones (sender_user_id, receiver_user_id, currency_id, importe, transaction_date) values
(1, 2, 1, 5000.00, '2024-01-10'),
(3, 5, 1, 12500.50, '2024-01-12'),
(4, 1, 2, 75.25, '2024-01-15'),
(6, 7, 1, 8000.00, '2024-01-18'),
(8, 3, 3, 60.75, '2024-01-20'),
(2, 9, 1, 15000.00, '2024-01-22'),
(10, 4, 2, 120.40, '2024-01-25'),
(5, 11, 1, 9500.90, '2024-01-28'),
(12, 6, 3, 45.60, '2024-02-02'),
(7, 13, 1, 20000.00, '2024-02-05'),
(14, 8, 2, 300.15, '2024-02-07'),
(9, 15, 1, 7200.00, '2024-02-10'),
(11, 10, 3, 88.30, '2024-02-12'),
(13, 12, 1, 6400.50, '2024-02-15'),
(15, 14, 2, 50.75, '2024-02-18');

select * from transacciones;


-- 1. Consulta para obtener el nombre de la moneda elegida por un usuario en específico.
select u.nombre, m.currency_name
from usuarios u
join transacciones t on u.user_id = t.sender_user_id
join monedas m on t.currency_id = m.currency_id
where u.user_id = 1;

-- 2. Consulta para obtener todas las transacciones registradas.
select * from transacciones;

-- 3. Consulta para obtener todas las transacciones realizadas por un usuario específico.
select * from transacciones where sender_user_id = 15

-- 4. Sentencia DML para modificar el campo de correo electrónico de un usuario específico.
update usuarios
set email = 'lucho_rojas@email.cl'
where user_id = 5;

select nombre, email
from usuarios
where user_id = 5;

-- 5. Sentencia para eliminar los datos de una transacción (eliminado de la fila completa).
delete from transacciones where transaction_id = 11;
