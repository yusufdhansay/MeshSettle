const express = require('express')
const { listAccounts } = require('../controllers/account.controller')

const router = express.Router()

router.get('/', listAccounts)

module.exports = router