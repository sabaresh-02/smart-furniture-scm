const express = require("express");
const router = express.Router();

router.get("/", (req, res) => {
  res.json({
    totalOrders: 120,
    pendingOrders: 15,
    suppliers: 18,
    revenue: 250000
  });
});

module.exports = router;