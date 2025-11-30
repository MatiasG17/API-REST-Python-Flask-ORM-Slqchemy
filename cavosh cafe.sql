drop database if exists bdciberelectrik;


create database bdciberelectrik ;


use bdciberelectrik;


use bdciberelectrik;


create table categoria (

codcat int primary key auto_increment,
nomcat varchar(40)binary character set utf8 collate utf8_bin not null,
estcat bit not null 
)engine =InnoDB character set= utf8;

CREATE TABLE marca (
    codmar INT PRIMARY KEY AUTO_INCREMENT,
    nommar VARCHAR(40) BINARY CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
    estmar BIT NOT NULL
) ENGINE=InnoDB CHARACTER SET=utf8;


drop table if exists producto;
create table producto (
codpro int primary key auto_increment,
nompro varchar(60) not null,
despro varchar(300)not null,
prepro double not null,
canpro int not null,
estpro bit not null,
codcat int not null,
codmar int not null,
foreign key(codcat) references categoria(codcat),
foreign key(codmar)references marca(codmar)
)engine =InnoDB character set=utf8;  


-- insertar datos
-- simples
-- categoria
insert into categoria(nomcat,estcat) values('Linea Blanca',1);
insert into categoria(nomcat,estcat) values('Entretenimiento',1);
insert into categoria(nomcat,estcat) values('Tecnologia',1);

-- marca
insert into marca(nommar,estmar) values('Indurama',1);
insert into marca(nommar,estmar) values('LG',1);
insert into marca(nommar,estmar) values('Lenovo',1);

-- cruzadas
-- producto
insert into producto(nompro,despro,prepro,canpro,estpro,codcat,
codmar) values('Cocina a gas de 4 hornillas','Cocina de aluminio 
de 4 hornillas, con horno de 8 lt. en color plateado, dorado o 
color negro, encendido electrico',1150,10,1,1,1);
insert into producto(nompro,despro,prepro,canpro,estpro,codcat,
codmar) values('Smart TV 49 pulgados','Televisor Smart TV 49 
pulgadas color azul, Wifi, 5G, control remoto inteligente',
1500,20,1,2,2);
insert into producto(nompro,despro,prepro,canpro,estpro,codcat,
codmar) values('Laptop Lenovo I7','Laptop Lenovo I7, disco duro 
SD de 500 GB, memoria RAM 12 GB, microprocesador de 8 nucleos, 
conexion a red, wifi, bluetooh, bateria de 6 celdas',5100,10,1,
3,3);

-- mostrando los datos de la base de datos
-- simples
select * from categoria;
select * from marca;

-- cruzadas
-- producto
select p.codpro, p.nompro, p.despro, p.prepro, p.canpro, 
p.estpro, c.nomcat, m.nommar from producto p inner join 
categoria c on p.codcat=c.codcat inner join marca m on
p.codmar=m.codmar;