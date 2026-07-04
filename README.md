# Smart Furniture Supply Chain Management System

A comprehensive supply chain management system for furniture businesses with features like inventory management, order tracking, supplier management, and AI-based delay prediction.

## 📋 Features

- **Dashboard**: Real-time overview of orders, pending items, and revenue
- **Inventory Management**: Track stock levels and reorder points
- **Supplier Management**: Manage suppliers with trust scores
- **Order Tracking**: Monitor order status and deliveries
- **AI Prediction**: Predict delivery delays using ML models
- **Trust Score System**: Rate and evaluate supplier performance
- **Reports**: Generate detailed analytics reports
- **User Authentication**: Secure login with JWT tokens

## 🛠️ Tech Stack

### Frontend
- HTML5
- CSS3
- JavaScript

### Backend
- Node.js
- Express.js
- MySQL
- JWT Authentication
- Bcrypt for password hashing

### Database
- MySQL 8.0+

## 📁 Project Structure

```
smart-furniture-scm/
├── frontend/
│   ├── index.html
│   └── style.css
├── backend/
│   ├── config/
│   │   └── db.js
│   ├── middleware/
│   │   └── auth.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── inventory.js
│   │   ├── orders.js
│   │   ├── supplier.js
│   │   └── dashboard.js
│   ├── package.json
│   └── server.js
├── database/
│   └── schema.sql
└── README.md
```

## 🚀 Getting Started

### Prerequisites
- Node.js (v14+)
- MySQL (v8.0+)
- npm or yarn

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/sabaresh-02/smart-furniture-scm.git
cd smart-furniture-scm
```

2. **Setup Database**
```bash
mysql -u root -p < database/schema.sql
```

3. **Install Backend Dependencies**
```bash
cd backend
npm install
```

4. **Start the Backend Server**
```bash
npm start
# or for development with auto-reload
npm run dev
```

The server will run on `http://localhost:5000`

5. **Open Frontend**
Open `frontend/index.html` in your browser or serve it using a local server.

## 📚 API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user

### Dashboard
- `GET /api/dashboard` - Get dashboard statistics

### Inventory
- `GET /api/inventory` - Get all inventory items
- `POST /api/inventory` - Add new inventory item

### Orders
- `GET /api/orders` - Get all orders

### Suppliers
- `GET /api/suppliers` - Get all suppliers

## 🔐 Default Credentials

- **Email**: admin@gmail.com
- **Password**: 123456

## 📊 Database Schema

The system includes the following tables:
- `users` - User accounts and roles
- `suppliers` - Supplier information
- `products` - Product catalog
- `orders` - Customer orders
- `deliveries` - Delivery tracking
- `inventory` - Stock management
- `notifications` - User notifications
- `ai_predictions` - ML-based predictions
- `supplier_scores` - Supplier ratings
- `reports` - Generated reports

## 🤝 Contributing

Contributions are welcome! Please follow the standard Git workflow:
1. Create a feature branch
2. Make your changes
3. Commit with clear messages
4. Push to your branch
5. Create a Pull Request

## 📝 License

This project is licensed under the MIT License.

## 📧 Support

For issues and questions, please create an issue in the repository.

---

**Built with ❤️ by Sabaresh**