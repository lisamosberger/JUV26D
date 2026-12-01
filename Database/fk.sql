-- skapa databas test01
drop database if exists test01;
create database if not exists test01;
use test01;
-- Skapa tabell för person med id, namn, pnr
create table if not exists person (
    id int primary key auto_increment,
    name varchar(50),
    pnr varchar(13) unique not null
);

-- lägg till en person
insert into person(name, pnr)
values ('Billy Leandersson','030916-0711'),
       ('Therese Liljedahl','900904-0826'),
       ('Sofi Ekblad','000218-6385');

select * from person;

-- skapa en tabell för hund med id, namn och ägare
create table dog
(
    id       int primary key auto_increment,
    name     varchar(255),
    owner_id int,
    data     json,
    foreign key (owner_id) references person (id)
);
-- Lägg till en hund
insert into dog(name, owner_id, data)
    value ('Buster', 1,
           '{
             "color": "black",
             "rase": "labrador",
             "age": 7,
             "chipped": true
           }');
insert into dog(name, owner_id, data)
    value ('Maja', 2,
           '{
             "age": 2,
             "chipped": false
           }');

select * from dog
where data-> '$.chipped' = false;

select * from dog
where data -> '$.age' > 3;




