const express = require('express');
const cors = require('cors');
const db = require('./db');
const app = express();

app.use(cors());
app.use(express.json());

// ROUTE: Get all content (The heart of Browsing)
app.get('/api/content', async (req, res) => {
    try {
        // Simple query to start
        const [rows] = await db.query('SELECT * FROM Content');
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.listen(5000, () => console.log('Server running on port 5000'));