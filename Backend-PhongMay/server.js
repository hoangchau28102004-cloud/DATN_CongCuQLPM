const express = require('express');
const cors = require('cors');
const db = require('./config/db');

const app = express();
app.use(cors());
app.use(express.json());

app.post('/api/login', (req, res) => {
  const { tai_khoan, mat_khau } = req.body;

  const sql = 'SELECT * FROM nguoi_dung WHERE tai_khoan = ? AND mat_khau = ?';
  db.query(sql, [tai_khoan, mat_khau], (err, results) => {
    if (err) {
      return res.status(500).json({ success: false, message: 'Lỗi server' });
    }

    if (results.length > 0) {
      const user = results[0];
      res.status(200).json({ 
        success: true, 
        message: 'Đăng nhập thành công',
        data: {
          id: user.id,
          tai_khoan: user.tai_khoan,
          ho_ten: user.ho_ten,
          vai_tro_id: user.vai_tro_id
        }
      });
    } else {
      res.status(401).json({ success: false, message: 'Sai tài khoản hoặc mật khẩu' });
    }
  });
});

const scheduleRoutes = require('./routes/schedule.routes');

app.use('/api/schedule', scheduleRoutes);


const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server API đang chạy tại http://localhost:${PORT}`);
});