const mysql = require('mysql2');

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root', // Tên user mặc định của XAMPP
  password: '', // Mật khẩu mặc định để trống
  database: 'pmcnttckc'
});

db.connect((err) => {
  if (err) {
    console.error('Lỗi kết nối CSDL:', err);
    return;
  }
  console.log('Đã kết nối thành công tới MySQL!');
});

module.exports = db;