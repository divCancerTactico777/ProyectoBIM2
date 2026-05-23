-- triggers 
-- accion: 	INSERT, UPDATE, DELETE
-- cuerpo: LISTA DE COMANDOS O COMANDO A REALIZAR
-- momento: BEFORE, AFTER
-- datos: NEW, OLD

use edutech_in4cm;

-- categorias 

insert into categorias values
(1,'Programación','Negocios','Inglés'),
(2,'Bases de datos','Marketing','Francés'),
(3,'Redes','Finanzas','Italiano'),
(4,'IA','Administración','Portugués'),
(5,'Web','Ventas','Alemán'),
(6,'Java','Contabilidad','Mandarín'),
(7,'Python','Emprendimiento','Japonés'),
(8,'C++','Publicidad','Coreano'),
(9,'Cloud','RRHH','Ruso'),
(10,'SQL','Logística','Árabe'),
(11,'DevOps','Comercio','Hindi'),
(12,'Ciberseguridad','Auditoría','Griego'),
(13,'Laravel','Importaciones','Hebreo'),
(14,'React','Exportaciones','Turco'),
(15,'Angular','Consultoría','Sueco'),
(16,'Node','Ecommerce','Noruego'),
(17,'Flutter','Facturación','Danés'),
(18,'AI Avanzada','Legal','Polaco'),
(19,'Big Data','Gestión','Ucraniano'),
(20,'IoT','Operaciones','Tailandés');

-- cursos 

INSERT INTO cursos VALUES
('C01','SQL Básico','Intro SQL','20h',1),
('C02','Java Básico','Intro Java','20h',2),
('C03','Python','Intro Python','30h',3),
('C04','Redes','Networking','25h',4),
('C05','Web Dev','HTML CSS','20h',5),
('C06','C++','Prog C++','30h',6),
('C07','Cloud','AWS Intro','40h',7),
('C08','Seguridad','Cyber','35h',8),
('C09','DevOps','CI/CD','20h',9),
('C10','IA','Machine Learning','50h',10),
('C11','JS','JavaScript','20h',11),
('C12','React','Frontend','30h',12),
('C13','Angular','Framework','25h',13),
('C14','Node','Backend','30h',14),
('C15','Flutter','Mobile','35h',15),
('C16','BigData','Datos','45h',16),
('C17','IoT','Dispositivos','40h',17),
('C18','Excel','Ofimática','15h',18),
('C19','Linux','SO','25h',19),
('C20','Git','Control','10h',20);

-- estudiantes 

INSERT INTO estudiantes VALUES
(1,'Juan','juan@mail.com','C01'),
(2,'Ana','ana@mail.com','C02'),
(3,'Luis','luis@mail.com','C03'),
(4,'Pedro','pedro@mail.com','C04'),
(5,'Sofia','sofia@mail.com','C05'),
(6,'Carlos','carlos@mail.com','C06'),
(7,'Maria','maria@mail.com','C07'),
(8,'Jose','jose@mail.com','C08'),
(9,'Lucia','lucia@mail.com','C09'),
(10,'Raul','raul@mail.com','C10'),
(11,'Elena','elena@mail.com','C11'),
(12,'David','david@mail.com','C12'),
(13,'Laura','laura@mail.com','C13'),
(14,'Miguel','miguel@mail.com','C14'),
(15,'Sara','sara@mail.com','C15'),
(16,'Andres','andres@mail.com','C16'),
(17,'Paola','paola@mail.com','C17'),
(18,'Diego','diego@mail.com','C18'),
(19,'Carmen','carmen@mail.com','C19'),
(20,'Alex','alex@mail.com','C20');


DELIMITER //

-- evitar cursos sin duración
CREATE TRIGGER _validar_duracion
BEFORE INSERT ON cursos
FOR EACH ROW
BEGIN
    IF NEW.duracion_total = '' THEN
        SIGNAL SQLSTATE '45000'
        -- Signal SQL state es para validar datos y mostrar mensajes 
        SET MESSAGE_TEXT = 'Duración no puede ser vacía';
        -- message_text es donde definimos el mensaje
    END IF;
END //

-- convertir nombre estudiante a mayúsculas
CREATE TRIGGER _mayus_estudiante
BEFORE INSERT ON estudiantes
FOR EACH ROW
BEGIN
    SET NEW.nombre_estudiante = UPPER(NEW.nombre_estudiante);
END //

DELIMITER ;


-- cursos con categoria
SELECT c.titulo, cat.tecnologia
FROM cursos c
INNER JOIN categorias cat
ON c.codigo_categoria = cat.codigo_categoria;

-- estudiantes y cursos
SELECT e.nombre_estudiante, c.titulo
FROM estudiantes e
INNER JOIN cursos c
ON e.codigo_curso = c.codigo_curso;


-- vista cursos y categoria
CREATE VIEW vista_cursos_categoria AS
SELECT c.codigo_curso, c.titulo, cat.tecnologia
FROM cursos c
INNER JOIN categorias cat
ON c.codigo_categoria = cat.codigo_categoria;

-- vista estudiantes y cursos
CREATE VIEW vista_estudiantes_cursos AS
SELECT e.nombre_estudiante, c.titulo
FROM estudiantes e
INNER JOIN cursos c
ON e.codigo_curso = c.codigo_curso;

-- vista total
CREATE VIEW vista_general AS
SELECT e.nombre_estudiante, c.titulo, cat.tecnologia
FROM estudiantes e
INNER JOIN cursos c ON e.codigo_curso = c.codigo_curso
INNER JOIN categorias cat ON c.codigo_categoria = cat.codigo_categoria;

