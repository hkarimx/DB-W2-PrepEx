const { Client } = require("pg");

const DB_USER = process.env.DB_USER || "hyfuser";
const DB_PASSWORD = process.env.DB_PASSWORD || "hyfpassword";
const DB_HOST = process.env.DB_HOST || "localhost";
const DB_PORT = process.env.DB_PORT || 5432;
const DB_NAME = process.env.DB_NAME || "recipes_w2_labels";

const client = new Client({
    host: DB_HOST,
    port: DB_PORT,
    user: DB_USER,
    password: DB_PASSWORD,
    database: DB_NAME,
});

async function connect() {
    if (!client._connected) {
        await client.connect();
        client._connected = true;
    }
}

async function runQuery(title, sql, params = []) {
    await connect();
    console.log(`\n=== ${title} ===`);
    try {
        const result = await client.query(sql, params);
        console.table(result.rows);
    } catch (err) {
        console.error("Query error:", err.message);
    }
}

async function close() {
    if (client._connected) {
        await client.end();
        client._connected = false;
    }
}

module.exports = { runQuery, close };
