const mysql = require("mysql2");


const connection = mysql.createConnection({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'cravebites_db'
});

connection.connect((err) => {
    if (err) throw err;
    console.log("Connected to the database!");
});

module.exports = connection;

