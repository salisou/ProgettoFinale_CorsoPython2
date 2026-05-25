from datetime import date
from fastapi import  APIRouter

from  database.db import get_connection

router = APIRouter(prefix="/Studenti", tags=["Studenti"])

# Get ALl
@router.get("/Get All Studenti")
def get_studenti():
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("Exec sp_GetAllStudenti")
    row = cursor.fetchall()
    columns = [col[0] for col in cursor.description]

    conn.close()

    return [dict(zip(columns, row)) for row in row]

@router.get("/{Studente_Id}")
def get_studenteById(Studente_Id: int):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("Exec sp_GetStudenteById ?", Studente_Id)
    rows = cursor.fetchall()

    if rows is None:
        return {"⚠️ Errore", "Studente non trovato"}

    columns = [col[0] for col in cursor.description]

    conn.close()


    return [dict(zip(columns, row)) for row in rows]


@router.get("/studente/{nome_studente}")
def get_studenteByName(nome_studente: str):
    conn = get_connection()
    cursor = conn.cursor()

    try:
        cursor.execute("Exec sp_GetStudenteByName ?", nome_studente)
        rows = cursor.fetchall()

        if not rows:
            conn.close()
            return {"Messaggio", "Studente non trovato"}

        columns = [col[0] for col in cursor.description]

        resultato = [dict(zip(columns, row)) for row in rows]

        return {"Messaggio": "ok", "Studente non trovato": resultato}
    finally:
        conn.close()

@router.post("/add Studente")
def add_studente(
    nome: str,
    cognome: str,
    data_nascita: date = None,
    email: str = None,
    telefono: str = None,
    codice_fiscale: str = None):

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("Exec sp_InsertStudente ?, ?, ?, ?, ?, ?",
                    nome,
                    cognome,
                    data_nascita,
                    email,
                    telefono,
                    codice_fiscale
                   )

    conn.commit()
    conn.close()

    return {"Messaggio": "Inserimento dello studente con successo🎉"}




@router.put("/update/{Studente_Id}")
def update_studente(Studente_Id: int,
                    nome: str,
                    cognome: str,
                    data_nascita: date = None,
                    email: str = None,
                    telefono: str = None,
                    codice_fiscale: str = None
                    ):

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("Exec sp_UpdateStudenteById ?, ?, ?, ?, ?, ?, ?",
                   Studente_Id,
                   nome,
                   cognome,
                   data_nascita,
                   email,
                   telefono,
                   codice_fiscale
                   )
    conn.commit()
    conn.close()

    return {"Messaggio": "Lo studente è stato eliminato con successo👨‍🎓👩‍🎓"}


@router.delete("/Delete/{Studente_Id}")
def delete_studente(Studente_Id: int):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("Exec sp_DeleteStudenteById ?", Studente_Id)

    conn.commit()
    conn.close()

    return {"Messaggio": "Lo studente è stato modificato con successo👨‍🎓👩‍🎓"}


