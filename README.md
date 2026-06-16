Leads Tracker — Sistema de Gestión de Clientes Potenciales

Aplicación web desarrollada con Python Flask, Tailwind CSS y MySQL, desplegada en AWS EC2.


URL de la Aplicación

http://100.56.141.231:5000

Arquitectura

Internet → IP Elástica (100.56.141.231) → serverWEB (Flask:5000) → serverBD (MySQL:3306)

ServidorFunciónIPserverWEBAplicación Flask100.56.141.231 (IP Elástica)serverBDBase de datos MySQL172.31.24.56 (IP privada)


Tecnologías


Backend: Python 3.12 + Flask
Frontend: Tailwind CSS 2.2.19
Base de Datos: MySQL 8.0
Infraestructura: AWS EC2 t3.micro (Ubuntu 22.04 LTS)


 Estructura del Proyecto

leads_app/
├── app.py                  # Aplicación principal Flask
├── config.py               # Configuración de base de datos
├── requirements.txt        # Dependencias Python
├── leads_crud.sql          # Sentencias SQL CRUD
├── static/
│   └── tailwind.min.css    # Tailwind CSS local
└── templates/
    ├── base.html           # Template base
    ├── index.html          # Página principal (formulario)
    └── leads.html          # Página de leads registrados


Base de Datos

sqlCREATE TABLE leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    interes_servicio VARCHAR(100) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

 Cómo ejecutar

bash# 1. Conectarse a serverWEB por SSH
ssh -i "keypair-leads.pem" ubuntu@100.56.141.231

# 2. Activar entorno virtual
cd ~/leads_app
source venv/bin/activate

# 3. Ejecutar la aplicación
python app.py


Funcionalidades


-Registrar nuevos leads mediante formulario
-Ver todos los leads registrados en tabla
-Almacenamiento en base de datos MySQL
-Diseño responsivo (Mobile-First)



👩Autora

Diana Felicita Huamani Espinoza — I.E.S.T.P. Valle Grande

Análisis de Sistemas — Junio 2026
