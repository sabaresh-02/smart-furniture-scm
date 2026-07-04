const express = require("express");
const router = express.Router();

router.get("/", (req, res) => {
  res.json([
    {
      supplier: "ABC Furniture",
      trustScore: 95
    },
    {
      supplier: "XYZ Wood",
      trustScore: 82
    }
  ]);
});

module.exports = router;