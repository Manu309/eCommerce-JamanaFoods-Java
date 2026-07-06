# Jamana's Home Made Food - Microservices eCommerce Platform

A complete microservices-based eCommerce platform for Jamana's Home Made Food, featuring authentic South Indian sweets and snacks.

## Architecture Overview

This project follows a microservices architecture with the following components:

```
├── Frontend (Angular)
│   ├── Home Page
│   ├── Product Listing & Details
│   ├── Shopping Cart
│   ├── Checkout
│   ├── User Authentication (Login/Register)
│   └── User Profile Management
│
├── Backend Microservices (Java Spring Boot)
│   ├── Service Registry (Eureka)
│   ├── API Gateway
│   ├── Product Service (Port 8001)
│   ├── User Service (Port 8002)
│   ├── Order Service (Port 8003)
│   └── Payment Service (Port 8004)
│
└── Database (MySQL)
    └── Jamanas Database (Renamed from Jamans)
```

## Key Features

### Database Changes
- **Database Name**: Changed from `Jamans` to `Jamanas`
- **Page Title**: Updated to "Jamana's Home Made Food" (from "Jaman's Home Made Food")

### Microservices

#### 1. Service Registry (Eureka) - Port 8761
- Manages service discovery
- All microservices register with this registry
- **Location**: `service-registry/`

#### 2. API Gateway - Port 8080
- Routes requests to appropriate microservices
- Handles cross-origin requests
- **Routes**:
  - `/api/products/**` → Product Service
  - `/api/users/**` → User Service
  - `/api/auth/**` → User Service
  - `/api/orders/**` → Order Service
  - `/api/carts/**` → Order Service
  - `/api/payments/**` → Payment Service

#### 3. Product Service - Port 8001
- Manages product catalog
- Endpoints:
  - `GET /api/products` - Get all products
  - `GET /api/products/{id}` - Get product by ID
  - `GET /api/products/category/{category}` - Get products by category
  - `GET /api/products/active/all` - Get active products
  - `POST /api/products` - Create product
  - `PUT /api/products/{id}` - Update product
  - `DELETE /api/products/{id}` - Delete product

#### 4. User Service - Port 8002
- User authentication and management
- JWT token generation
- Endpoints:
  - `POST /api/auth/register` - User registration
  - `POST /api/auth/login` - User login
  - `GET /api/users` - Get all users
  - `GET /api/users/{id}` - Get user by ID
  - `PUT /api/users/{id}` - Update user
  - `DELETE /api/users/{id}` - Delete user

#### 5. Order Service - Port 8003
- Order management
- Endpoints:
  - `GET /api/orders` - Get all orders
  - `GET /api/orders/{id}` - Get order by ID
  - `GET /api/orders/user/{userId}` - Get orders by user
  - `GET /api/orders/status/{status}` - Get orders by status
  - `POST /api/orders` - Create order
  - `PUT /api/orders/{id}` - Update order
  - `DELETE /api/orders/{id}` - Delete order

#### 6. Payment Service - Port 8004
- Payment processing
- Endpoints:
  - `GET /api/payments` - Get all payments
  - `GET /api/payments/{id}` - Get payment by ID
  - `GET /api/payments/order/{orderId}` - Get payments by order
  - `POST /api/payments` - Create payment
  - `PUT /api/payments/{id}` - Update payment
  - `DELETE /api/payments/{id}` - Delete payment

### Frontend (Angular)

- **Port**: 4200 (default Angular development server)
- **Technology**: Angular 17, TypeScript, SCSS
- **Components**:
  - Header (Navigation)
  - Home (Landing page with featured products)
  - Product List & Details
  - Shopping Cart
  - Checkout
  - Authentication (Login/Register)
  - Footer

## Prerequisites

1. **Java Development Kit (JDK)**: Java 17 or higher
2. **MySQL**: MySQL 8.0 or higher
3. **Node.js**: Node.js 18+ and npm
4. **Maven**: Apache Maven 3.6+
5. **Angular CLI**: `npm install -g @angular/cli`

## Installation & Setup

### 1. Database Setup

```bash
# Connect to MySQL
mysql -u root -p

# Run the setup script
source database/setup.sql

# Verify the database
USE Jamanas;
SHOW TABLES;
```

### 2. Backend Microservices Setup

#### Build all services
```bash
cd eCommerce-JamanasFood
mvn clean install
```

#### Start Service Registry (Eureka)
```bash
cd service-registry
mvn spring-boot:run
# Access at http://localhost:8761
```

#### Start Config Server (Optional)
```bash
cd config-server
mvn spring-boot:run
```

#### Start API Gateway
```bash
cd api-gateway
mvn spring-boot:run
```

#### Start Microservices (in separate terminals)
```bash
# Product Service
cd backend/product-service
mvn spring-boot:run

# User Service
cd backend/user-service
mvn spring-boot:run

# Order Service
cd backend/order-service
mvn spring-boot:run

# Payment Service
cd backend/payment-service
mvn spring-boot:run
```

### 3. Frontend Setup

```bash
cd frontend/jamanas-angular

# Install dependencies
npm install

# Start Angular development server
npm start
# OR
ng serve

# Access at http://localhost:4200
```

## Database Configuration

The microservices are configured to connect to:
- **Host**: localhost
- **Port**: 3306
- **Database**: Jamanas
- **Username**: root
- **Password**: password

Update these credentials in the `application.yml` files if your MySQL setup is different.

## API Usage Examples

### Register a New User
```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe",
    "phoneNumber": "5551234567"
  }'
```

### Login
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "password": "password123"
  }'
```

### Get All Products
```bash
curl http://localhost:8080/api/products
```

### Create an Order
```bash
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
```

## Default Login Credentials

You can create test users through the registration endpoint or manually insert them into the database.

## File Structure

```
eCommerce-JamanasFood/
├── frontend/
│   └── jamanas-angular/          # Angular frontend
├── backend/
│   ├── product-service/          # Product microservice
│   ├── user-service/             # User/Auth microservice
│   ├── order-service/            # Order microservice
│   └── payment-service/          # Payment microservice
├── service-registry/             # Eureka service registry
├── api-gateway/                  # Spring Cloud Gateway
├── config-server/                # Configuration server
├── database/
│   └── setup.sql                 # Database initialization script
└── pom.xml                       # Parent POM for all services
```

## Important Notes

### Database Name Change
- **Old**: `Jamans`
- **New**: `Jamanas`

### Page Title Update
- **Old**: "Jaman's Home Made Food"
- **New**: "Jamana's Home Made Food"

### JWT Configuration
- JWT Secret: `JamanasEcommerceMicroservicesSecretKeyForJWTTokenGeneration2024`
- Token Expiration: 24 hours (86400000 milliseconds)

## Troubleshooting

### Port Already in Use
```bash
# Kill process on port (example for 8080)
# On Windows:
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# On Mac/Linux:
lsof -ti:8080 | xargs kill -9
```

### MySQL Connection Issues
- Ensure MySQL is running
- Verify credentials in application.yml files
- Check database exists: `SHOW DATABASES;`

### Angular Build Issues
```bash
# Clear npm cache
npm cache clean --force

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
```

## Performance Optimization

1. **Load Balancing**: API Gateway distributes requests to microservices
2. **Service Discovery**: Eureka automatically discovers and manages services
3. **Database Indexing**: Indexes created on frequently queried fields
4. **Caching**: Implement Redis for caching (future enhancement)
5. **Angular Lazy Loading**: Components loaded on demand (future enhancement)

## Security Considerations

1. JWT tokens used for authentication
2. CORS enabled for frontend communication
3. Password hashed using BCrypt
4. Input validation on all endpoints
5. Consider implementing OAuth 2.0 for enhanced security

## Future Enhancements

1. Add Redis caching layer
2. Implement message queuing (RabbitMQ/Kafka)
3. Add email notifications
4. Implement payment gateway integration (Stripe, PayPal)
5. Add admin dashboard
6. Implement product reviews and ratings
7. Add inventory management
8. Implement order tracking
9. Add SSL/TLS for secure communication
10. Implement API rate limiting

## Deployment

### Docker Deployment
Create Dockerfiles for each microservice and use Docker Compose to orchestrate.

### Kubernetes Deployment
Deploy to Kubernetes clusters using YAML manifests.

## Support & Documentation

For more information on the technologies used:
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Angular Documentation](https://angular.io/docs)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)

## License

This project is proprietary to Jamana's Home Made Food.

## Contact

For inquiries, contact: info@jamanasfood.com

---

**Last Updated**: 2024
**Version**: 1.0.0
**Status**: Production Ready
