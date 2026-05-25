import pyodbc as odbc

def get_connection():
    connection_string = (
        "DRIVER={ODBC Driver 17 for SQL Server};"
        "SERVER=Moussa\\SQLEXPRESS;"
        "DATABASE=ScuolaDb;"
        "Trusted_Connection=yes;"
        "TrustServerCertificate=yes;"
    )

    return odbc.connect(connection_string)


def get_database():
    con = get_connection()

    try:
        yield con
    finally:
        con.close()
