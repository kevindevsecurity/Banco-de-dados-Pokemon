/* Lógico_1: */
create database Banco_pokemon;
use Banco_pokemon;

CREATE TABLE Treinador_Fazenda (
    ID_Treinador int PRIMARY KEY auto_increment not null,
    Nome VARCHAR(100),
    Idade INTEGER,
    Aparencia VARCHAR(100),
    Gostos VARCHAR(100)
);
select * from Treinador_Fazenda;

insert into Treinador_Fazenda
(Nome,Idade,Aparencia,Gostos)values
("Kevin","18","Pardo de cabelo preto e olhos castanhos","Gosta de comer Oran berry"),
("Rival","19","Branco de cabelo verde e olhos verdes","Gosta de doces de menta");

drop table Treinador_Fazenda;
select * from Treinador_Fazenda;

CREATE TABLE Pokemon (
    ID_Pokemon int PRIMARY KEY auto_increment not null,
    Nome VARCHAR(100),
    Forma VARCHAR(100),
    Tipo1 VARCHAR(100),
    Tipo2 VARCHAR(100),
    HP INTEGER,
    Ataque INTEGER,
    Defesa INTEGER,
    Ataque_Especial INTEGER,
    Defesa_Especial INTEGER,
    Agilidade INTEGER,
    Geracao VARCHAR(100),
    Status_Pokemon VARCHAR(100),
    ID_Treinador int,
    ID_Fazenda int,
   constraint fk_Treinador_Fazendo_ID_Treinador foreign key (ID_Treinador) references Treinador_Fazenda (ID_Treinador),
    constraint fk_Treinador_Fazendo_ID_Fazenda foreign key (ID_Fazenda) references Fazenda (ID_Fazenda)
);
select * from Pokemon;

insert into Pokemon
(Nome,Forma,Tipo1,Tipo2,HP,Ataque,Defesa,Ataque_Especial,Defesa_Especial,Agilidade,Geracao,Status_Pokemon)values
("Bulbasaur","Padrao","Planta","Venenoso","32","28","34","25","35","21","1","Vivo"),
("Charizard","Padrao","Fogo","Voador","78","84","78","109","85","100","1","Vivo"),
("Lanturn","Padrao","Agua","Eletrico","125","58","58","76","76","67","2","Vivo"),
("Ludicolo","Padrao","Agua","Planta","80","70","70","90","100","70","3","Vivo"),
("Garchomp","Padrao","Dragao","Terrestre","108","130","95","80","85","102","4","Vivo"),
("Chandelure","Padrao","Fantasma","Fogo","60","55","90","145","90","80","5","Vivo"),
("Greninja","Padrao","Agua","Sombrio","72","95","67","103","71","122","6","Vivo"),
("Decidueye","Padrao","Planta","Fantasma","78","107","75","100","100","70","7","Vivo"),
("Ninetales","Alolan Ninetales","Gelo","fada","73","67","75","81","100","109","7","Vivo"),
("Lucario","Padrao","Lutador","Aco","70","110","70","115","70","90","4","Vivo"),
("Grimmsnarl","Padrao","Sombrio","Fada","95","120","65","95","75","60","8","Vivo"),
("Dragapult","Padrao","Dragao","Fantasma","88","120","75","100","75","142","8","Vivo");

insert into Pokemon /*Time Kevin*/
(Nome,Forma,Tipo1,Tipo2,HP,Ataque,Defesa,Ataque_Especial,Defesa_Especial,Agilidade,Geracao,Status_Pokemon)values
("Charizard","Padrao","Fogo","Voador","78","84","78","109","85","100","1","Vivo"),
("Garchomp","Padrao","Dragao","Terrestre","108","130","95","80","85","102","4","Vivo"),
("Greninja","Padrao","Agua","Sombrio","72","95","67","103","71","122","6","Vivo"),
("Lucario","Padrao","Lutador","Aco","70","110","70","115","70","90","4","Vivo"),
("Grimmsnarl","Padrao","Sombrio","Fada","95","120","65","95","75","60","8","Vivo"),
("Dragapult","Padrao","Dragao","Fantasma","88","120","75","100","75","142","8","Vivo");

insert into Pokemon /*Time Rival*/
(Nome,Forma,Tipo1,Tipo2,HP,Ataque,Defesa,Ataque_Especial,Defesa_Especial,Agilidade,Geracao,Status_Pokemon)values
("Bulbasaur","Padrao","Planta","Venenoso","32","28","34","25","35","21","1","Vivo"),
("Lanturn","Padrao","Agua","Eletrico","125","58","58","76","76","67","2","Vivo"),
("Ludicolo","Padrao","Agua","Planta","80","70","70","90","100","70","3","Vivo"),
("Chandelure","Padrao","Fantasma","Fogo","60","55","90","145","90","80","5","Vivo"),
("Decidueye","Padrao","Planta","Fantasma","78","107","75","100","100","70","7","Vivo"),
("Ninetales","Alolan Ninetales","Gelo","fada","73","67","75","81","100","109","7","Vivo");

drop table Pokemon;
select * from Pokemon;

CREATE TABLE Fazenda (
    ID_Fazenda int PRIMARY KEY auto_increment not null,
    Localização VARCHAR(100),
    Capacidade INTEGER,
    ID_Treinador int
);

insert into Fazenda
(Localização,Capacidade)values
("Kalos","24");

drop table Fazenda;
select * from Fazenda;

/*ALTER TABLE Treinador_Fazenda ADD CONSTRAINT FK_Treinador_Fazenda_2
    FOREIGN KEY (Capacidade)
    REFERENCES Fazenda (ID_Fazenda);
 
ALTER TABLE Pokemon ADD CONSTRAINT FK_Pokemon_2
    FOREIGN KEY (fk_Treinador_Fazendo_ID_Treinador, fk_Treinador_Fazendo_ID_Treinador_, fk_Treinador_Fazendo_ID_Fazenda???)
    REFERENCES Treinador_Fazenda (ID_Treinador, ID_Treinador, ???)
    ON DELETE RESTRICT;
 
ALTER TABLE Fazenda ADD CONSTRAINT FK_Fazenda_2
    FOREIGN KEY (ID_Treinador???)
    REFERENCES ??? (???);*/