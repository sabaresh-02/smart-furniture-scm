const express = require("express");
const router = express.Router();

router.get("/", (req, res) => {
  res.json([
    {
      id: 1,
      product: "Sofa",
      quantity: 10,
      status: "Pending"
    },
    {
      id: 2,
      product: "Table",
      quantity: 5,
      status: "Delivered"
    }
  ]);
});

module.exports = router;