const db = require("../config/db");

const User = {
  getAll: (callback) => {
    db.query("SELECT * FROM users", callback);
  },

  create: (data, callback) => {
    const sql =
      "INSERT INTO users (nom, email, password, role, fonction) VALUES (?,?,?,?,?)";
    db.query(sql, data, callback);
  },

  update: (id, data, callback) => {
    const sql =
      "UPDATE users SET nom=?, email=?, role=?, fonction=? WHERE id=?";
    db.query(sql, [...data, id], callback);
  },

  delete: (id, callback) => {
    db.query("DELETE FROM users WHERE id=?", [id], callback);
  }
};

module.exports = User;
