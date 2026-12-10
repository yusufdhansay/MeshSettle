require('dotenv').config()

const app = require('./src/app')
const pool = require('./src/config/db')

const port = Number(process.env.PORT || 3000)

async function start() {
    if (!process.env.DATABASE_URL) {
        throw new Error('DATABASE_URL is missing from .env')
    }

    await pool.query('SELECT 1')

    app.listen(port, () => {
        console.log(`MeshSettle running on port ${port}`)
    })
}

start().catch((error) => {
    console.error('Could not start MeshSettle:', error.message)
    process.exit(1)
})