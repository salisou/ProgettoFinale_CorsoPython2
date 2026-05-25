from fastapi import APIRouter
from database.db import get_connection

router = APIRouter(
    prefix="/Corsi",
    tags=["Corsi"]
)



# =========================================================
# GET ALL CORSI
# =========================================================

@router.get("/GetAll")
def get_all_corsi():

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute("EXEC sp_GetCorsi")

        rows = cursor.fetchall()

        columns = [col[0] for col in cursor.description]

        return [
            dict(zip(columns, row))
            for row in rows
        ]

    finally:
        conn.close()


# =========================================================
# GET CORSO BY ID
# =========================================================
@router.get("/id/{CorsoId}")
def get_corso_by_id(CorsoId: int):

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            "EXEC sp_GetCorsoById ?",
            CorsoId
        )

        rows = cursor.fetchall()

        if not rows:

            return {
                "messaggio": "Corso non trovato"
            }

        columns = [col[0] for col in cursor.description]

        return [
            dict(zip(columns, row))
            for row in rows
        ]

    finally:
        conn.close()


# =========================================================
# GET CORSO BY NAME
# =========================================================

@router.get("/nome/{NomeCorso}")
def get_corso_by_name(NomeCorso: str):

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            "EXEC sp_GetCorsoByName ?",
            NomeCorso
        )

        rows = cursor.fetchall()

        if not rows:

            return {
                "messaggio": "Corso non trovato"
            }

        columns = [col[0] for col in cursor.description]

        return [
            dict(zip(columns, row))
            for row in rows
        ]

    finally:
        conn.close()


# =========================================================
# INSERT CORSO
# =========================================================

@router.post("/Add")
def add_corso(
    NomeCorso: str,
    DescrizioneCorso: str = None,
    Crediti: int = None,
    Durata: int = None
):

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            """
            EXEC sp_InsertCorso
                ?, ?, ?, ?
            """,
            NomeCorso,
            DescrizioneCorso,
            Crediti,
            Durata
        )

        conn.commit()

        return {
            "messaggio": "Corso inserito con successo"
        }

    finally:
        conn.close()


# =========================================================
# UPDATE CORSO
# =========================================================

@router.put("/Update/{CorsoId}")
def update_corso(
    CorsoId: int,
    NomeCorso: str,
    DescrizioneCorso: str = None,
    Crediti: int = None,
    Durata: int = None
):

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            """
            EXEC sp_UpdateCorso
                ?, ?, ?, ?, ?
            """,
            CorsoId,
            NomeCorso,
            DescrizioneCorso,
            Crediti,
            Durata
        )

        conn.commit()

        return {
            "messaggio": "Corso aggiornato con successo"
        }

    finally:
        conn.close()


# =========================================================
# DELETE CORSO
# =========================================================

@router.delete("/Delete/{CorsoId}")
def delete_corso(CorsoId: int):

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            "EXEC sp_DeleteCorso ?",
            CorsoId
        )

        conn.commit()

        return {
            "messaggio": "Corso eliminato con successo"
        }

    finally:
        conn.close()


# =========================================================
# COUNT CORSI
# =========================================================

@router.get("/Count")
def count_corsi():
    conn = get_connection()
    cursor = conn.cursor()

    try:
        cursor.execute("EXEC sp_CountCorsi")
        row = cursor.fetchone()
        return {"count": row[0]}

    finally:
        conn.close()


# =========================================================
# CORSI SENZA STUDENTI
# =========================================================

@router.get("/SenzaStudenti")
def get_corsi_senza_studenti():

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            "EXEC sp_GetCorsiSenzaStudenti"
        )

        rows = cursor.fetchall()

        columns = [col[0] for col in cursor.description]

        return [
            dict(zip(columns, row))
            for row in rows
        ]

    finally:
        conn.close()


# =========================================================
# CORSO PIÙ FREQUENTATO
# =========================================================

@router.get("/PiuFrequentato")
def corso_piu_frequentato():

    conn = get_connection()
    cursor = conn.cursor()

    try:

        cursor.execute(
            "EXEC sp_CorsoPiuFrequentato"
        )

        rows = cursor.fetchall()

        columns = [col[0] for col in cursor.description]

        return [
            dict(zip(columns, row))
            for row in rows
        ]

    finally:
        conn.close()
