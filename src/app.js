const express = require('express')
const accountRouter = require('./routes/account.routes')

const app = express()

app.use(express.json())

app.get('/health', (req, res) => {
    res.json({ status: 'ok', service: 'MeshSettle' })
})

app.use('/api/accounts', accountRouter)
module.exports = app