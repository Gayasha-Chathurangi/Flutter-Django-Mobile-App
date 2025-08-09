import sqlite3

def init_db():
    conn = sqlite3.connect('calculator.db')
    c = conn.cursor()
    c.execute('''
        CREATE TABLE IF NOT EXISTS calculations (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            num1 REAL,
            num2 REAL,
            operation TEXT,
            result REAL,
            timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    conn.commit()
    conn.close()

def insert_calculation(num1, num2, operation, result):
    conn = sqlite3.connect('calculator.db')
    c = conn.cursor()
    c.execute('''
        INSERT INTO calculations (num1, num2, operation, result)
        VALUES (?, ?, ?, ?)
    ''', (num1, num2, operation, result))
    conn.commit()
    conn.close()

pokedex = [
    {"id": 1, "name": "Bulbasaur", "type": "Grass"},
    {"id": 2, "name": "Charmander", "type": "Fire"},
    {"id": 3, "name": "Squirtle", "type": "Water"}
]
