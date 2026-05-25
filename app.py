from fastapi import FastAPI
from database.db import get_database
# from routers.Studenti_routers import routers as studenti_routers
# from routers.Corsi_routers import routers as corsi_routers
# Per cambiare la porta uvicorn app:app --reload --port 8080

from fastapi import FastAPI
from database.db import get_connection

from routers.Studenti_routers import router as studenti_router
from routers.Corsi_routers import router as Corsi_routers

# Unica istanza FastAPI
app = FastAPI(title="Gestione Studenti")

# Router ScuolaDb
app.include_router(studenti_router)
app.include_router(Corsi_routers)

# --- API ScuolaDb ---
@app.get("/tabelle")
def lista_tabelle():
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("EXEC sp_ListaTabelle")
    tabelle = [row[0] for row in cursor.fetchall()]

    conn.close()
    return {"tabelle": tabelle}


@app.get("/tabella/{nome_tabella}")
def leggi_tabella(nome_tabella: str):
    conn = get_connection()
    cursor = conn.cursor()

    query = f"SELECT * FROM [{nome_tabella}]"
    cursor.execute(query)

    columns = [col[0] for col in cursor.description]
    rows = cursor.fetchall()

    conn.close()

    result = [dict(zip(columns, row)) for row in rows]
    return result
