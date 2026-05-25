USE ScuolaDb;
GO


/* =========================================================
   STORED PROCEDURE STUDENTI
========================================================= */

-- INSERT STUDENTE
CREATE PROCEDURE sp_InsertStudente
    @Nome NVARCHAR(50),
    @Cognome NVARCHAR(50),
    @Email NVARCHAR(150),
    @CodiceFiscale CHAR(16),
    @DataNascita DATE,
    @Telefono NVARCHAR(20)
AS
BEGIN

    INSERT INTO Studenti(
        Nome,
        Cognome,
        Email,
        CodiceFiscale,
        DataNascita,
        Telefono
    )
    VALUES(
        @Nome,
        @Cognome,
        @Email,
        @CodiceFiscale,
        @DataNascita,
        @Telefono
    )

END
GO


-- GET ALL STUDENTI
CREATE PROCEDURE sp_GetStudenti
AS
BEGIN

    SELECT *
    FROM Studenti

END
GO


-- GET STUDENTE BY ID
CREATE PROCEDURE sp_GetStudenteById
    @StudenteId INT
AS
BEGIN

    SELECT *
    FROM Studenti
    WHERE StudenteId = @StudenteId

END
GO


-- GET STUDENTE BY NAME
CREATE PROCEDURE sp_GetStudenteByName
    @Nome NVARCHAR(50)
AS
BEGIN

    SELECT *
    FROM Studenti
    WHERE Nome LIKE '%' + @Nome + '%'

END
GO


-- UPDATE STUDENTE
CREATE PROCEDURE sp_UpdateStudente
    @StudenteId INT,
    @Nome NVARCHAR(50),
    @Cognome NVARCHAR(50),
    @Email NVARCHAR(150),
    @CodiceFiscale CHAR(16),
    @DataNascita DATE,
    @Telefono NVARCHAR(20)
AS
BEGIN

    UPDATE Studenti
    SET
        Nome = @Nome,
        Cognome = @Cognome,
        Email = @Email,
        CodiceFiscale = @CodiceFiscale,
        DataNascita = @DataNascita,
        Telefono = @Telefono
    WHERE StudenteId = @StudenteId

END
GO


-- DELETE STUDENTE
CREATE PROCEDURE sp_DeleteStudente
    @StudenteId INT
AS
BEGIN

    DELETE FROM Studenti
    WHERE StudenteId = @StudenteId

END
GO


/* =========================================================
   STORED PROCEDURE CORSI
========================================================= */

-- INSERT CORSO
CREATE PROCEDURE sp_InsertCorso
    @NomeCorso NVARCHAR(100),
    @DescrizioneCorso NVARCHAR(256),
    @Crediti INT,
    @Durata INT
AS
BEGIN

    INSERT INTO Corsi(
        NomeCorso,
        DescrizioneCorso,
        Crediti,
        Durata
    )
    VALUES(
        @NomeCorso,
        @DescrizioneCorso,
        @Crediti,
        @Durata
    )

END
GO


-- GET CORSI
CREATE PROCEDURE sp_GetCorsi
AS
BEGIN

    SELECT *
    FROM Corsi

END
GO


-- UPDATE CORSO
CREATE PROCEDURE sp_UpdateCorso
    @CorsoId INT,
    @NomeCorso NVARCHAR(100),
    @DescrizioneCorso NVARCHAR(256),
    @Crediti INT,
    @Durata INT
AS
BEGIN

    UPDATE Corsi
    SET
        NomeCorso = @NomeCorso,
        DescrizioneCorso = @DescrizioneCorso,
        Crediti = @Crediti,
        Durata = @Durata
    WHERE CorsoId = @CorsoId

END
GO


-- DELETE CORSO
CREATE PROCEDURE sp_DeleteCorso
    @CorsoId INT
AS
BEGIN

    DELETE FROM Corsi
    WHERE CorsoId = @CorsoId

END
GO


/* =========================================================
   STORED PROCEDURE DOCENTI
========================================================= */

-- INSERT DOCENTE
CREATE PROCEDURE sp_InsertDocente
    @Nome NVARCHAR(50),
    @Cognome NVARCHAR(50),
    @Email NVARCHAR(150),
    @Specializzazione NVARCHAR(100)
AS
BEGIN

    INSERT INTO Docenti(
        Nome,
        Cognome,
        Email,
        Specializzazione
    )
    VALUES(
        @Nome,
        @Cognome,
        @Email,
        @Specializzazione
    )

END
GO


-- GET DOCENTI
CREATE PROCEDURE sp_GetDocenti
AS
BEGIN

    SELECT *
    FROM Docenti

END
GO


-- UPDATE DOCENTE
CREATE PROCEDURE sp_UpdateDocente
    @DocenteId INT,
    @Nome NVARCHAR(50),
    @Cognome NVARCHAR(50),
    @Email NVARCHAR(150),
    @Specializzazione NVARCHAR(100)
AS
BEGIN

    UPDATE Docenti
    SET
        Nome = @Nome,
        Cognome = @Cognome,
        Email = @Email,
        Specializzazione = @Specializzazione
    WHERE DocenteId = @DocenteId

END
GO


-- DELETE DOCENTE
CREATE PROCEDURE sp_DeleteDocente
    @DocenteId INT
AS
BEGIN

    DELETE FROM Docenti
    WHERE DocenteId = @DocenteId

END
GO


/* =========================================================
   STORED PROCEDURE AULE
========================================================= */

-- INSERT AULA
CREATE PROCEDURE sp_InsertAula
    @NomeAula NVARCHAR(150),
    @Capacita INT
AS
BEGIN

    INSERT INTO Aule(
        NomeAula,
        Capacita
    )
    VALUES(
        @NomeAula,
        @Capacita
    )

END
GO


-- GET AULE
CREATE PROCEDURE sp_GetAule
AS
BEGIN

    SELECT *
    FROM Aule

END
GO


-- UPDATE AULA
CREATE PROCEDURE sp_UpdateAula
    @AulaId INT,
    @NomeAula NVARCHAR(150),
    @Capacita INT
AS
BEGIN

    UPDATE Aule
    SET
        NomeAula = @NomeAula,
        Capacita = @Capacita
    WHERE AulaId = @AulaId

END
GO


-- DELETE AULA
CREATE PROCEDURE sp_DeleteAula
    @AulaId INT
AS
BEGIN

    DELETE FROM Aule
    WHERE AulaId = @AulaId

END
GO


/* =========================================================
   STORED PROCEDURE ISCRIZIONI
========================================================= */

-- INSERT ISCRIZIONE
CREATE PROCEDURE sp_InsertIscrizione
    @StudenteId INT,
    @CorsoId INT,
    @DataIscrizione DATE
AS
BEGIN

    INSERT INTO Iscrizioni(
        StudenteId,
        CorsoId,
        DataIscrizione
    )
    VALUES(
        @StudenteId,
        @CorsoId,
        @DataIscrizione
    )

END
GO


-- GET ISCRIZIONI
CREATE PROCEDURE sp_GetIscrizioni
AS
BEGIN

    SELECT *
    FROM Iscrizioni

END
GO


-- DELETE ISCRIZIONE
CREATE PROCEDURE sp_DeleteIscrizione
    @IscrizioneId INT
AS
BEGIN

    DELETE FROM Iscrizioni
    WHERE IscrizioneId = @IscrizioneId

END
GO


/* =========================================================
   STORED PROCEDURE LEZIONI
========================================================= */

-- INSERT LEZIONE
CREATE PROCEDURE sp_InsertLezione
    @CorsoId INT,
    @AulaId INT,
    @DataLezione DATE,
    @OraInizio TIME,
    @OraFine TIME
AS
BEGIN

    INSERT INTO Lezioni(
        CorsoId,
        AulaId,
        DataLezione,
        OraInizio,
        OraFine
    )
    VALUES(
        @CorsoId,
        @AulaId,
        @DataLezione,
        @OraInizio,
        @OraFine
    )

END
GO


-- GET LEZIONI
CREATE PROCEDURE sp_GetLezioni
AS
BEGIN

    SELECT *
    FROM Lezioni

END
GO


-- DELETE LEZIONE
CREATE PROCEDURE sp_DeleteLezione
    @LezioneId INT
AS
BEGIN

    DELETE FROM Lezioni
    WHERE LezioneId = @LezioneId

END
GO


/* =========================================================
   STORED PROCEDURE DOCENTICORSO
========================================================= */

-- INSERT DOCENTE CORSO
CREATE PROCEDURE sp_InsertDocenteCorso
    @DocenteId INT,
    @CorsoId INT
AS
BEGIN

    INSERT INTO DocentiCorso(
        DocenteId,
        CorsoId
    )
    VALUES(
        @DocenteId,
        @CorsoId
    )

END
GO


-- GET DOCENTI CORSO
CREATE PROCEDURE sp_GetDocentiCorso
AS
BEGIN

    SELECT *
    FROM DocentiCorso

END
GO


-- DELETE DOCENTE CORSO
CREATE PROCEDURE sp_DeleteDocenteCorso
    @Id INT
AS
BEGIN

    DELETE FROM DocentiCorso
    WHERE Id = @Id

END
GO



/* =========================================================
   JOIN STUDENTI + ISCRIZIONI + CORSI
========================================================= */

CREATE PROCEDURE sp_GetStudentiConCorsi
AS
BEGIN

    SELECT
        s.StudenteId,
        s.Nome,
        s.Cognome,
        c.CorsoId,
        c.NomeCorso,
        i.DataIscrizione
    FROM Studenti s
    INNER JOIN Iscrizioni i
        ON s.StudenteId = i.StudenteId
    INNER JOIN Corsi c
        ON i.CorsoId = c.CorsoId

END
GO


/* =========================================================
   JOIN DOCENTI + CORSI
========================================================= */

CREATE PROCEDURE sp_GetDocentiConCorsi
AS
BEGIN

    SELECT
        d.DocenteId,
        d.Nome,
        d.Cognome,
        d.Specializzazione,
        c.CorsoId,
        c.NomeCorso
    FROM Docenti d
    INNER JOIN DocentiCorso dc
        ON d.DocenteId = dc.DocenteId
    INNER JOIN Corsi c
        ON dc.CorsoId = c.CorsoId

END
GO


/* =========================================================
   JOIN LEZIONI + AULE + CORSI
========================================================= */

CREATE PROCEDURE sp_GetLezioniComplete
AS
BEGIN

    SELECT
        l.LezioneId,
        c.NomeCorso,
        a.NomeAula,
        l.DataLezione,
        l.OraInizio,
        l.OraFine
    FROM Lezioni l
    INNER JOIN Corsi c
        ON l.CorsoId = c.CorsoId
    LEFT JOIN Aule a
        ON l.AulaId = a.AulaId

END
GO


/* =========================================================
   STUDENTI SENZA CORSI
========================================================= */

CREATE PROCEDURE sp_GetStudentiSenzaCorsi
AS
BEGIN

    SELECT
        s.*
    FROM Studenti s
    LEFT JOIN Iscrizioni i
        ON s.StudenteId = i.StudenteId
    WHERE i.IscrizioneId IS NULL

END
GO


/* =========================================================
   CORSI SENZA STUDENTI
========================================================= */

CREATE PROCEDURE sp_GetCorsiSenzaStudenti
AS
BEGIN

    SELECT
        c.*
    FROM Corsi c
    LEFT JOIN Iscrizioni i
        ON c.CorsoId = i.CorsoId
    WHERE i.IscrizioneId IS NULL

END
GO


/* =========================================================
   RINOMINARE COLONNA
========================================================= */

CREATE PROCEDURE sp_RinominaColonna
    @Tabella NVARCHAR(100),
    @VecchioNome NVARCHAR(100),
    @NuovoNome NVARCHAR(100)
AS
BEGIN

    DECLARE @SQL NVARCHAR(MAX)

    SET @SQL =
        'EXEC sp_rename '''
        + @Tabella + '.' + @VecchioNome +
        ''', '''
        + @NuovoNome +
        ''', ''COLUMN'''

    EXEC(@SQL)

END
GO


/* =========================================================
   AGGIUNGERE VALORI DI DEFAULT AI NULL
========================================================= */

CREATE PROCEDURE sp_AggiornaEmailVuote
AS
BEGIN

    UPDATE Studenti
    SET Email = 'email_non_disponibile@gmail.com'
    WHERE Email IS NULL

END
GO


CREATE PROCEDURE sp_AggiornaTelefonoVuoto
AS
BEGIN

    UPDATE Studenti
    SET Telefono = 'Non disponibile'
    WHERE Telefono IS NULL

END
GO


/* =========================================================
   SOSTITUIRE VALORI NULL IN UNA SELECT
========================================================= */

CREATE PROCEDURE sp_GetStudentiConDefault
AS
BEGIN

    SELECT
        StudenteId,
        Nome,
        Cognome,

        ISNULL(Email, 'Email mancante') AS Email,

        ISNULL(Telefono, 'Telefono mancante') AS Telefono,

        ISNULL(
            CONVERT(VARCHAR, DataNascita),
            'Data mancante'
        ) AS DataNascita

    FROM Studenti

END
GO


/* =========================================================
   CONTARE STUDENTI
========================================================= */

CREATE PROCEDURE sp_CountStudenti
AS
BEGIN

    SELECT COUNT(*) AS TotaleStudenti
    FROM Studenti

END
GO


/* =========================================================
   CONTARE CORSI
========================================================= */

CREATE PROCEDURE sp_CountCorsi
AS
BEGIN

    SELECT COUNT(*) AS TotaleCorsi
    FROM Corsi

END
GO


/* =========================================================
   MEDIA CREDITI CORSI
========================================================= */

CREATE PROCEDURE sp_AvgCrediti
AS
BEGIN

    SELECT AVG(Crediti) AS MediaCrediti
    FROM Corsi

END
GO


/* =========================================================
   CORSO CON PIÙ STUDENTI
========================================================= */

CREATE PROCEDURE sp_CorsoPiuFrequentato
AS
BEGIN

    SELECT TOP 1
        c.NomeCorso,
        COUNT(i.StudenteId) AS TotaleStudenti
    FROM Corsi c
    INNER JOIN Iscrizioni i
        ON c.CorsoId = i.CorsoId
    GROUP BY c.NomeCorso
    ORDER BY TotaleStudenti DESC

END
GO


/* =========================================================
   CERCA STUDENTI PER COGNOME
========================================================= */

CREATE PROCEDURE sp_SearchStudenteByCognome
    @Cognome NVARCHAR(50)
AS
BEGIN

    SELECT *
    FROM Studenti
    WHERE Cognome LIKE '%' + @Cognome + '%'

END
GO


/* =========================================================
   ORDINARE STUDENTI
========================================================= */

CREATE PROCEDURE sp_GetStudentiOrdinati
AS
BEGIN

    SELECT *
    FROM Studenti
    ORDER BY Cognome ASC, Nome ASC

END
GO


/* =========================================================
   STUDENTI MAGGIORENNI
========================================================= */

CREATE PROCEDURE sp_GetStudentiMaggiorenni
AS
BEGIN

    SELECT *
    FROM Studenti
    WHERE DATEDIFF(YEAR, DataNascita, GETDATE()) >= 18

END
GO


/* =========================================================
   LEZIONI DI OGGI
========================================================= */

CREATE PROCEDURE sp_GetLezioniDiOggi
AS
BEGIN

    SELECT *
    FROM Lezioni
    WHERE DataLezione = CAST(GETDATE() AS DATE)

END
GO


/* =========================================================
   ISCRIZIONI RECENTI
========================================================= */

CREATE PROCEDURE sp_GetUltimeIscrizioni
AS
BEGIN

    SELECT TOP 10 *
    FROM Iscrizioni
    ORDER BY DataIscrizione DESC

END
GO
