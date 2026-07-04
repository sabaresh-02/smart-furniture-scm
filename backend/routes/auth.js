const express = require("express");
const router = express.Router();
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const db = require("../config/db");

// Register
router.post("/register", async (req, res) => {
  const { full_name, email, password, role, phone } = req.body;
  const hashPassword = await bcrypt.hash(password, 10);

  db.query(
    "INSERT INTO users(full_name,email,password,role,phone) VALUES(?,?,?,?,?)",
    [full_name, email, hashPassword, role, phone],
    (err) => {
      if (err) {
        return res.json({
          success: false,
          message: err.message
        });
      }
      res.json({
        success: true,
        message: "Registration Successful"
      });
    }
  );
});

// Login
router.post("/login", (req, res) => {
  const { email, password } = req.body;

  db.query(
    "SELECT * FROM users WHERE email=?",
    [email],
    async (err, result) => {
      if (err) throw err;

      if (result.length == 0) {
        return res.json({
          success: false,
          message: "User Not Found"
        });
      }

      const validPassword = await bcrypt.compare(
        password,
        result[0].password
      );

      if (!validPassword) {
        return res.json({
          success: false,
          message: "Invalid Password"
        });
      }

      const token = jwt.sign(
        {
          id: result[0].user_id,
          role: result[0].role
        },
        "FurnitureSecretKey",
        { expiresIn: "24h" }
      );

      res.json({
        success: true,
        token: token,
        user: {
          id: result[0].user_id,
          name: result[0].full_name,
          role: result[0].role
        }
      });
    }
  );
});

module.exports = router;