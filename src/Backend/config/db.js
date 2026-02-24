const mysql = require("mysql2");

const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "",
  database: "gestion_absenteisme"
});

db.connect((err) => {
  if (err) {
    console.error("Erreur connexion DB:", err);
  } else {
    console.log(" MySQL connecté");
  }
});

module.exports = db;
