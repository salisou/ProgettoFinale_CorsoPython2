from datetime import date
from idlelib import query

from fastapi import  APIRouter

from  database.db import get_connection

router = APIRouter(prefix="/Corsi", tags=["Corsi"])

# Get ALl
@router.get("/Get All Corsi")
def get_allCorsi():
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("EXEC sp_GetAllCorsi")
    row = cursor.fetchall()
    columns = [col[0] for col in cursor.description]

    conn.close()

    return [dict(zip(columns, row)) for row in row]

@router.get("/{CorsoId}")
def get_CorsoById(CorsoId: int):
     conn = get_connection()
     cursor = conn.cursor()

     cursor.execute("EXEC sp_GetCorsoById ?", CorsoId)

     rows = cursor.fetchall()

     if rows is None:
         return {"⚠️ Errore", "Corso non trovato"}

     columns = [col[0] for col in cursor.description]

     conn.close()

     return [dict(zip(columns, row)) for row in rows]




