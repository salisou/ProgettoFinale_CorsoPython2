# simile alla classe studenti
from sqlalchemy import Column, Integer, String, Date, CHAR


class Corsi:
    __tablename__ = 'Corsi'

    CorsoId = Column(Integer, primary_key=True)
    NomeCorso = Column(String(50), nullable=False)
    DescrizioneCorso = Column(String(50), nullable=False)
    Crediti = Column(Integer, nullable=True)
    Durata = Column(Integer, nullable=True)
