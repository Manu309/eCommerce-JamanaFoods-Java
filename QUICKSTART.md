& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p# Quick Start Guide - Jamana's Home Made Food Microservices

This guide will help you get the application up and running in minutes.

## Option 1: Using Docker Compose (Recommended)

### Prerequisites
- Docker
- Docker Compose

### Steps

1. **Clone/Extract the project**
   ```bash
   cd eCommerce-JamanasFood
   ```

2. **Start all services**
   ```bash
   docker-compose up -d
   ```

3. **Wait for services to start** (usually 2-3 minutes)
   ```bash
   docker-compose logs -f
   ```

4. **Access the application**
   - Frontend: http://localhost:4200
   - API Gateway: http://localhost:8080
   - Service Registry (Eureka): http://localhost:8761

5. **Stop services**
   ```bash
   docker-compose down
   ```

---

## Option 2: Manual Setup

### Prerequisites
- Java 17+
- MySQL 8.0+
- Node.js 18+
- Angular CLI

### Step 1: Setup Database

```bash
# Open MySQL command line
mysql -u root -p

# Run setup script
source database/setup.sql

# Verify
USE Jamanas;
SHOW TABLES;
```

### Step 2: Start Microservices

Open 5 terminal windows:

**Terminal 1 - Service Registry:**
```bash
cd service-registry
mvn clean spring-boot:run
# Wait until you see: "Tomcat started on port(s): 8761"
```

**Terminal 2 - API Gateway:**
```bash
cd api-gateway
mvn clean spring-boot:run
# Wait until registered with Eureka
```

**Terminal 3 - Product Service:**
```bash
cd backend/product-service
mvn clean spring-boot:run
```

**Terminal 4 - User Service:**
```bash
cd backend/user-service
mvn clean spring-boot:run
```

**Terminal 5 - Order & Payment Services (Optional):**
```bash
cd backend/order-service
mvn clean spring-boot:run
# In another terminal:
cd backend/payment-service
mvn clean spring-boot:run
```

### Step 3: Start Angular Frontend

```bash
cd frontend/jamanas-angular
npm install
ng serve
```

### Step 4: Access the Application

- **Frontend**: http://localhost:4200
- **Eureka Dashboard**: http://localhost:8761
- **API Endpoints**: http://localhost:8080/api

---

## Key Endpoints

### Authentication
```bash
# Register
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123",
    "firstName": "Test",
    "lastName": "User",
    "phoneNumber": "5551234567"
  }'

# Login
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "password": "password123"
  }'
```

### Products
```bash
# Get all products
curl http://localhost:8080/api/products

# Get product by ID
curl http://localhost:8080/api/products/1

# Get products by category
curl http://localhost:8080/api/products/category/Sweets
```

### Orders
```bash
# Create order
curl -X POST http://localhost:8080/api/orders \
  -H "Content-Type: application/json" \
  -d '{
    "userId": 1,
    "totalAmount": 49.99,
    "status": "PENDING",
    "shippingAddress": "123 Main St",
    "shippingCity": "Austin",
    "shippingState": "TX",
    "shippingZip": "78701",
    "paymentMethod": "credit_card"
  }'

# Get orders by user
curl http://localhost:8080/api/orders/user/1
```

---

## Troubleshooting

### Port Already in Use (Windows)
```powershell
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Port Already in Use (Mac/Linux)
```bash
lsof -ti:8080 | xargs kill -9
```

### MySQL Connection Error
1. Ensure MySQL is running
2. Check credentials (default: root/password)
3. Verify Jamanas database exists

### Angular Build Error
```bash
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

### Services Not Registering with Eureka
- Check if Service Registry is running on port 8761
- Wait 30 seconds for services to register
- Check Eureka dashboard: http://localhost:8761

---

## Default Test Data

Sample products are automatically inserted during database setup:

1. Laddus Assorted - $15.99
2. Katlis - Gram Flour - $12.99
3. Murukulu - $8.99
4. Mixture Special - $10.99
5. Chekkalu - $9.99
6. Kajas - $14.99

---

## Testing the Application

### Step 1: Register
1. Go to http://localhost:4200
2. Click "Register"
3. Fill in user details
4. Click "Register"

### Step 2: Login
1. Click "Login"
2. Enter username and password
3. Click "Login"

### Step 3: Browse Products
1. Click "Shop"
2. View products
3. Click "View Details" for more info

### Step 4: Add to Cart
1. Select quantity
2. Click "Add to Cart"
3. Click "Cart" to view

### Step 5: Checkout
1. Click "Proceed to Checkout"
2. Enter shipping details
3. Select payment method
4. Click "Place Order"

---

## Important Endpoints Status

Once services are running, you should see:

| Service | Port | URL |
|---------|------|-----|
| Eureka (Service Registry) | 8761 | http://localhost:8761 |
| API Gateway | 8080 | http://localhost:8080 |
| Product Service | 8001 | http://localhost:8001 |
| User Service | 8002 | http://localhost:8002 |
| Order Service | 8003 | http://localhost:8003 |
| Payment Service | 8004 | http://localhost:8004 |
| Angular Frontend | 4200 | http://localhost:4200 |

---

## Configuration Changes

### Database Name
- Changed from `Jamans` to `Jamanas`
- Location: `database/setup.sql`

### Page Title
- Changed to: "Jamana's Home Made Food"
- Location: `frontend/jamanas-angular/src/index.html`

### JWT Configuration
- Secret: `JamanasEcommerceMicroservicesSecretKeyForJWTTokenGeneration2024`
- Token Expiration: 24 hours
- Location: `backend/user-service/src/main/resources/application.yml`

---

## Next Steps

1. Customize branding and colors
2. Add more products to the database
3. Implement payment gateway (Stripe, PayPal)
4. Add email notifications
5. Deploy to production (AWS, Azure, GCP)

---

## Support

For issues or questions, refer to the main README.md file.

---

**Happy Shopping! 🎉**
