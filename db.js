const sqlite3 = require('sqlite3')
const { open } = require('sqlite')

const connectDB = async () => {
  try {
    const db = await open({
      filename: 'shoppingCart.db',
      driver: sqlite3.Database,
    })
    console.log('Database connected')
    return db
  } catch (error) {
    console.error('Database connection failed:', error.message)
    process.exit(1)
  }
}

module.exports = connectDB