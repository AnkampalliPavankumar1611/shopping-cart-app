const express = require('express')
const connectDB = require('./db')

const usersRouter = require('./routes/users')
const itemsRouter = require('./routes/items')
const cartRouter = require('./routes/cart')
const ordersRouter = require('./routes/orders')

const app = express()
app.use(express.json())

let db = null

// Initialize DB and Server
const initializeServer = async () => {
  try {
    db = await connectDB()
    app.locals.db = db

    app.listen(3000, () => {
      console.log('Server running at http://localhost:3000')
    })
  } catch (error) {
    console.error('DB Error:', error.message)
    process.exit(1)
  }
}

initializeServer()

// Routes
app.use('/users', usersRouter)
app.use('/items', itemsRouter)
app.use('/cart', cartRouter)
app.use('/orders', ordersRouter)

// Default route
app.get('/', (req, res) => {
  res.send('Shopping Cart Backend is Running')
})

module.exports = app