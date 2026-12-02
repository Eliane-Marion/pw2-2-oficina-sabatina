CREATE TABLE OficinaSabatina (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    nomeOficina VARCHAR(100) NOT NULL,
    tutor VARCHAR(100) NOT NULL,
    sala VARCHAR(50) NOT NULL,
    vagasMaximas INT NOT NULL,
    totalInscritos INT NOT NULL,
    lotada BIT NOT NULL
);