const express = require('express');
const cors = require('cors');
const db = require('./db');
const app = express();

app.use(cors());
app.use(express.json());

// ROUTE: Get all content (The heart of Browsing)
app.get('/api/content', async (req, res) => {
    try {
        // This query joins Content with the Bridge table, then joins the Bridge with Genres
        const query = `
            SELECT 
                c.*, 
                GROUP_CONCAT(g.name) AS genres
            FROM Content c
            LEFT JOIN Content_Genres cg ON c.content_id = cg.content_id
            LEFT JOIN Genres g ON cg.genre_id = g.genre_id
            GROUP BY c.content_id
        `;
        
        const [rows] = await db.query(query);

        // Clean up the string "Animation,Comedy" into a real Javascript Array ["Animation", "Comedy"]
        const formattedRows = rows.map(item => ({
            ...item,
            genres: item.genres ? item.genres.split(',') : []
        }));

        res.json(formattedRows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.listen(5000, () => console.log('Server running on port 5000'));