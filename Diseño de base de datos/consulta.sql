PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Mascotas (
    id_mascota INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    especie TEXT NOT NULL,
    raza TEXT,
    fecha_nacimiento TEXT
);

CREATE TABLE IF NOT EXISTS Veterinarios (
    id_veterinario INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    especialidad TEXT NOT NULL,
    telefono TEXT,
    correo TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS Consultas (
    id_consulta INTEGER PRIMARY KEY AUTOINCREMENT,
    id_mascota INTEGER NOT NULL,
    id_veterinario INTEGER NOT NULL,
    fecha_consulta TEXT NOT NULL,
    motivo TEXT NOT NULL,
    diagnostico TEXT,
    costo REAL NOT NULL CHECK (costo >= 0),
    FOREIGN KEY (id_mascota) REFERENCES Mascotas(id_mascota),
    FOREIGN KEY (id_veterinario) REFERENCES Veterinarios(id_veterinario)
);

INSERT INTO Mascotas (nombre, especie, raza, fecha_nacimiento) VALUES
('Max', 'Perro', 'Chihuahua', '2021-11-13'),
('Luna', 'Gato', 'Siames', '2022-04-20'),
('Rocky', 'Perro', 'Pastor aleman', '2020-08-15'),
('Mia', 'Gato', 'Persa', '2023-01-10'),
('Toby', 'Perro', 'Poodle', '2021-06-05');

INSERT INTO Veterinarios (nombre, especialidad, telefono, correo) VALUES
('Laura Perez', 'Medicina general', '809-555-0101', 'laura@papolovet.com'),
('Carlos Mendez', 'Cirugia', '809-555-0102', 'carlos@papolovet.com'),
('Ana Rodriguez', 'Dermatologia', '809-555-0103', 'ana@papolovet.com'),
('Jose Ramirez', 'Odontologia veterinaria', '809-555-0104', 'jose@papolovet.com'),
('Maria Castillo', 'Vacunacion', '809-555-0105', 'maria@papolovet.com');

INSERT INTO Consultas
(id_mascota, id_veterinario, fecha_consulta, motivo, diagnostico, costo) VALUES
(1, 1, '2026-10-02', 'Revision general', 'Mascota en buen estado', 1200.00),
(2, 5, '2026-10-04', 'Vacunacion', 'Vacunas aplicadas correctamente', 1500.00),
(3, 2, '2026-10-07', 'Dolor en una pata', 'Requiere seguimiento despues de tratamiento', 2500.00),
(1, 3, '2026-10-12', 'Picazon en la piel', 'Irritacion leve de la piel', 1800.00),
(4, 1, '2026-10-15', 'Perdida de apetito', 'Se recomienda observacion y control', 1300.00),
(5, 4, '2026-10-18', 'Revision dental', 'Limpieza dental recomendada', 2000.00);

SELECT c.id_consulta, m.nombre AS mascota, m.especie,
       v.nombre AS veterinario, v.especialidad,
       c.fecha_consulta, c.motivo, c.diagnostico, c.costo
FROM Consultas AS c
INNER JOIN Mascotas AS m ON c.id_mascota = m.id_mascota
INNER JOIN Veterinarios AS v ON c.id_veterinario = v.id_veterinario
ORDER BY c.fecha_consulta;
