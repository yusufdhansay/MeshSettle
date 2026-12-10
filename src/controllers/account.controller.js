const pool = require('../config/db')

async function listAccounts(req, res) {
    const { rows } = await pool.query(`
        SELECT
            id,
            handle,
            display_name AS "displayName",
            balance_paise AS "balancePaise"
        FROM accounts
        ORDER BY handle
    `)

    return res.json({ accounts: rows })
}

module.exports = { listAccounts }