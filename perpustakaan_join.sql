CREATE DATABASE perpustakaan_join;

USE perpustakaan_join;

CREATE TABLE penerbit (
  idpenerbit INT AUTO_INCREMENT PRIMARY KEY,
  penerbit VARCHAR(100)
);

CREATE TABLE pengarang (
  idpengarang INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100)
);

CREATE TABLE buku (
  idbuku INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(150),
  idpenerbit INT,
  FOREIGN KEY (idpenerbit) REFERENCES penerbit(idpenerbit)
);

CREATE TABLE buku_pengarang (
  idbuku INT,
  idpengarang INT,
  PRIMARY KEY (idbuku, idpengarang),
  FOREIGN KEY (idbuku) REFERENCES buku(idbuku),
  FOREIGN KEY (idpengarang) REFERENCES pengarang(idpengarang)
);

INSERT INTO penerbit (penerbit) VALUES
('Erlangga'), ('Andi'), ('Informatika');

INSERT INTO pengarang (nama) VALUES
('Agus Harjoko'),
('Sri Hartati'),
('Sri Kusumadewi'),
('Ali Zaki'),
('Edi Kurniawan'),
('Sri Wulandari');

INSERT INTO buku (judul, idpenerbit) VALUES
('Digital Image Processing and Recognition', 1),
('Fuzzy Inference System', 1),
('Basis Data MySQL', 2),
('Aplikasi Kasir Sederhana', 2),
('Genetic Algorithm', 2),
('Artificial Intelligence', 3);

INSERT INTO buku_pengarang VALUES
(1, 1),
(2, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 2),
(6, 2),
(6, 3),
(6, 6);

SELECT judul, nama AS "pengarang", penerbit
FROM buku
NATURAL JOIN penerbit
NATURAL JOIN buku_pengarang
NATURAL JOIN pengarang;

CREATE TABLE petugas (
  idpetugas INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100),
  no_hp CHAR(15),
  alamat VARCHAR(100)
);

CREATE TABLE kelola_pengarang (
  kdkelola INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  idpetugas INT,
  idpengarang INT,
  jnskelola VARCHAR(100),
  waktu TIME,
  tanggal DATE,
  FOREIGN KEY (idpetugas) REFERENCES petugas(idpetugas),
  FOREIGN KEY (idpengarang) REFERENCES pengarang(idpengarang)
);

CREATE TABLE kelola_buku (
  kdkelola INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  idbuku INT,
  idpetugas INT,
  jnskelola VARCHAR(100),
  waktu TIME,
  tanggal DATE,
  FOREIGN KEY (idbuku) REFERENCES buku(idbuku),
  FOREIGN KEY (idpetugas) REFERENCES petugas(idpetugas)
);

CREATE TABLE kelola_penerbit (
  kdkelola INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  idpenerbit INT,
  idpetugas INT,
  jnskelola VARCHAR(100),
  waktu TIME,
  tanggal DATE,
  FOREIGN KEY (idpenerbit) REFERENCES penerbit(idpenerbit),
  FOREIGN KEY (idpetugas) REFERENCES petugas(idpetugas)
);

CREATE TABLE kelola_BP (
  kdkelola INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  idbp VARCHAR(12),
  idpetugas INT,
  jnskelola VARCHAR(100),
  waktu TIME,
  tanggal DATE,
  FOREIGN KEY (idpetugas) REFERENCES petugas(idpetugas)
);

INSERT INTO petugas 
VALUES 
  (NULL, 'moeljoko', '082254661234', 'jl. abadi no 39b pelaihari'),
  (NULL, 'sari amalia', '082211224321', 'jl. perintis no 123a pelaihari');
  
SELECT * FROM petugas;

INSERT INTO kelola_pengarang
VALUES
  (NULL, 1, 1, 'insert', '08:20:05', '2017-05-01'),
  (NULL, 1, 2, 'insert', '08:21:00', '2017-05-01'),
  (NULL, 1, 3, 'insert', '08:21:45', '2017-05-01'),
  (NULL, 1, 4, 'insert', '08:22:36', '2017-05-01'),
  (NULL, 1, 5, 'insert', '08:23:06', '2017-05-01');

SELECT * FROM kelola_pengarang;

SELECT 
    kdkelola, 
    petugas.nama AS 'nama petugas', 
    pengarang.nama AS 'nama pengarang', 
    jnskelola AS 'jenis pengelolaan', 
    tanggal, 
    waktu 
FROM 
    petugas, 
    kelola_pengarang, 
    pengarang 
WHERE 
    petugas.idpetugas = kelola_pengarang.idpetugas 
    AND pengarang.idpengarang = kelola_pengarang.idpengarang;
    
    SELECT 
    kelola_pengarang.*, 
    petugas.no_hp 
FROM 
    kelola_pengarang 
LEFT JOIN 
    petugas ON kelola_pengarang.idpetugas = petugas.idpetugas;
    
    SELECT
    kelola_pengarang.*,
    petugas.no_hp
FROM
    petugas
LEFT JOIN
    kelola_pengarang ON kelola_pengarang.idpetugas = petugas.idpetugas;
    
    SELECT
    kelola_pengarang.*,
    petugas.no_hp
FROM
    kelola_pengarang
RIGHT JOIN
    petugas ON kelola_pengarang.idpetugas = petugas.idpetugas;
    
    SELECT
    kelola_pengarang.*,
    petugas.no_hp
FROM
    petugas
RIGHT JOIN
    kelola_pengarang ON kelola_pengarang.idpetugas = petugas.idpetugas;
    
    SELECT 
    kdkelola, 
    petugas.nama AS 'nama petugas', 
    pengarang.nama AS 'nama pengarang', 
    jnskelola AS 'jenis pengelolaan', 
    tanggal, 
    waktu 
FROM 
    kelola_pengarang 
INNER JOIN 
    pengarang ON kelola_pengarang.idpengarang = pengarang.idpengarang 
INNER JOIN 
    petugas ON kelola_pengarang.idpetugas = petugas.idpetugas;