-- Christian García - 20023529
-- drop database if exists edutech_in4cm;
create database if not exists edutech_in4cm;
use edutech_in4cm;

-- cursos 
create table cursos(
	codigo_curso varchar(100) primary key,
    titulo text,
    descripcion text,
    duracion_total varchar(100) not null
);

-- modulos 
create table modulos(
	id_modulo int primary key,
    nombre varchar(100),
    especialidad varchar(100),
    codigo_curso varchar (100)
);

-- instructoes 
create table instructores(
	dni varchar(8) primary key,
    nombre varchar(100),
    especialidad varchar(100),
	codigo_categoria int
);

-- estudiantes
create table estudiantes(
	id_estudiante int primary key,
    nombre_estudiante varchar(100),
    correo varchar(100) not null,
    codigo_curso varchar(100)
);

-- categorias 
create table categorias(
	codigo_categoria int primary key,
	tecnologia varchar(100),
    negocios varchar(100),
    idiomas varchar(100)
);

-- PROCEDIMIENTOS ALMACENADOS

-- INSERTAR CURSO

Delimiter //
create procedure insertar_curso(
    in _codigo varchar(100),
    in _titulo text,
    in _descripcion text,
    in _duracion varchar(100),
    in _categoria int)
begin
    insert into cursos(codigo_curso, titulo, descripcion, duracion_total, codigo_categoria)
    valueS (_codigo, _titulo, _descripcion, _duracion, _categoria);
end;
Delimiter ;

-- INSERTAR ESTUDIANTE

Delimiter //

create procedure insertar_estudiante(
    in _id int,
    in _nombre varchar(100),
    in _correo varchar(100),
    in _curso varchar(100))
begin
    insert into estudiantes(id_estudiante, nombre_estudiante, correo, codigo_curso)
    values (_id, _nombre, _correo, _curso);
end;
Delimiter ;

-- CONSULTAR CURSOS CON CATEGORIA

Delimiter //

create procedure obtener_cursos_cat()
begin
    select c.codigo_curso, c.titulo, c.duracion_total, cat.codigo_categoria
    from cursos c
    inner join categorias cat 
    on c.codigo_categoria = cat.codigo_categoria;
end;
Delimiter ;

-- ACTUALIZAR INSTRUCTOR
Delimiter // 

create procedure actualizar_instructor(
    IN _dni varchar(8),
    IN _nombre varchar(100),
    IN _especialidad varchar(100),
    IN _categoria int)
begin
    update instructores
    set nombre = _nombre,
        especialidad = _especialidad,
        codigo_categoria = _categoria
    where dni = _dni;
end;
Delimiter ;

-- ELIMINAR CURSO

Delimiter //

create procedure eliminar_curso(
    in _codigo varchar(100))
begin
   
delete from inscripciones where codigo_curso = _codigo;
    delete from estudiantes where codigo_curso = _codigo;
    delete from modulos where codigo_curso = _codigo;
	delete from cursos where codigo_curso = _codigo;
end;
Delimiter ;

-- TABLAS DE ENTIDADES 

  
 alter table modulos
 add constraint fk_modulo_curso foreign key (codigo_curso) references cursos(codigo_curso); 
  
 alter table cursos
 add constraint fk_curso_categoria foreign key (codigo_categoria) references categorias(codigo_categoria);

 alter table instructores
 add constraint fk_instructor_categoria foreign key (codigo_categoria) references categorias(codigo_categoria);
  
 alter table estudiantes
 add constraint fk_estudiante_curso foreign key (codigo_curso) references cursos(codigo_curso);
  
alter table inscripciones
add constraint fk_insc_estudiante foreign key (id_estudiante) references estudiantes(id_estudiante),
add constraint fk_insc_curso foreign key (codigo_curso) references cursos(codigo_curso);

 
