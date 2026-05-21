require('dotenv').config();
const mysql = require('mysql2');
const DB_HOST = process.env.DB_HOST || 'localhost';
const DB_PORT = process.env.DB_PORT ? parseInt(process.env.DB_PORT, 10) : 3306;
const DB_USER = process.env.DB_USER || 'root';
const DB_PASSWORD = process.env.DB_PASSWORD || '';
const DB_NAME = process.env.DB_NAME || 'pmcnttckc';

const db = mysql.createConnection({
  host: DB_HOST,
  port: DB_PORT,
  user: DB_USER,
  password: DB_PASSWORD,
  database: DB_NAME,
});

db.connect((err) => {
  if (err) {
    console.error('Lỗi kết nối CSDL:', err.message || err);
    return;
  }
  console.log(`Đã kết nối thành công tới MySQL ${DB_HOST}:${DB_PORT}/${DB_NAME} as ${DB_USER}`);
});

module.exports = db;