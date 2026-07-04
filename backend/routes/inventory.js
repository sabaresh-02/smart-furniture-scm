const express = require("express");
const router = express.Router();
const db = require("../config/db");

router.get("/", (req, res) => {
  db.query("SELECT * FROM inventory", (err, result) => {
    if (err) throw err;
    res.json(result);
  });
});

router.post("/", (req, res) => {
  const { product, stock, reorder } = req.body;
  db.query(
    "INSERT INTO inventory(product,stock,reorder_level) VALUES(?,?,?)",
    [product, stock, reorder]
  );
  res.json({
    message: "Inventory Added"
  });
});

module.exports = router;