from flask import Flask, render_template, request, redirect, url_for, flash
import mysql.connector
from config import DB_CONFIG

app = Flask(__name__)
app.secret_key = 'leads_secret_key'

def get_db():
    return mysql.connector.connect(**DB_CONFIG)

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/leads')
def leads():
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    cursor.execute('SELECT * FROM leads ORDER BY fecha_registro DESC')
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return render_template('leads.html', leads=data)

@app.route('/registrar', methods=['POST'])
def registrar():
    nombre = request.form['nombre_completo']
    correo = request.form['correo_electronico']
    telefono = request.form['telefono']
    interes = request.form['interes_servicio']

    try:
        conn = get_db()
        cursor = conn.cursor()
        cursor.execute(
            'INSERT INTO leads (nombre_completo, correo_electronico, telefono, interes_servicio) VALUES (%s, %s, %s, %s)',
            (nombre, correo, telefono, interes)
        )
        conn.commit()
        cursor.close()
        conn.close()
        flash('Lead registrado exitosamente!', 'success')
    except mysql.connector.IntegrityError:
        flash('El correo ya está registrado!', 'error')

    return redirect(url_for('index'))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False, threaded=True)
