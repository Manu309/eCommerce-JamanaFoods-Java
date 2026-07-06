# Deployment Guide - Jamana's Home Made Food

This guide covers deployment of the microservices eCommerce platform to different environments.

## Table of Contents
1. [Local Development Deployment](#local-development)
2. [Docker Deployment](#docker-deployment)
3. [Kubernetes Deployment](#kubernetes-deployment)
4. [AWS Deployment](#aws-deployment)
5. [Production Considerations](#production-considerations)

---

## Local Development

### Prerequisites
- Java 17+
- MySQL 8.0+
- Node.js 18+
- Maven 3.6+
- Angular CLI

### Deployment Steps

1. **Clone the repository**
   ```bash
   cd eCommerce-JamanasFood
   ```

2. **Setup database**
   ```bash
   mysql -u root -p < database/setup.sql
   ```

3. **Build all services**
   ```bash
   mvn clean install
   ```

4. **Start services in order**
   ```bash
   # Terminal 1: Service Registry
   cd service-registry && mvn spring-boot:run

   # Terminal 2: API Gateway
   cd api-gateway && mvn spring-boot:run

   # Terminal 3+: Microservices
   cd backend/product-service && mvn spring-boot:run
   cd backend/user-service && mvn spring-boot:run
   cd backend/order-service && mvn spring-boot:run
   cd backend/payment-service && mvn spring-boot:run
   ```

5. **Start Angular frontend**
   ```bash
   cd frontend/jamanas-angular
   npm install
   ng serve
   ```

---

## Docker Deployment

### Prerequisites
- Docker
- Docker Compose

### Deployment Steps

1. **Build Docker images**
   ```bash
   # Build specific service
   docker build -f service-registry/Dockerfile -t jamanas-registry service-registry/
   docker build -f api-gateway/Dockerfile -t jamanas-gateway api-gateway/
   docker build -f backend/product-service/Dockerfile -t jamanas-product backend/product-service/
   # ... repeat for other services
   ```

2. **Create Dockerfile for each microservice** (if not exists)
   ```dockerfile
   FROM openjdk:17-jdk-slim
   COPY target/service-name-1.0.0.jar app.jar
   ENTRYPOINT ["java", "-jar", "app.jar"]
   ```

3. **Use Docker Compose**
   ```bash
   docker-compose up -d
   docker-compose logs -f
   ```

4. **Access services**
   ```
   Frontend: http://localhost:4200
   API Gateway: http://localhost:8080
   Eureka: http://localhost:8761
   ```

5. **Stop services**
   ```bash
   docker-compose down
   ```

### Docker Compose Configuration
See `docker-compose.yml` for complete configuration.

---

## Kubernetes Deployment

### Prerequisites
- Kubernetes cluster (Minikube, EKS, GKE, AKS)
- kubectl CLI
- Docker images pushed to registry (Docker Hub, ECR, GCR)

### Deployment Steps

1. **Create Kubernetes manifests** (`k8s/`)

   **MySQL StatefulSet:**
   ```yaml
   apiVersion: apps/v1
   kind: StatefulSet
   metadata:
     name: mysql
   spec:
     serviceName: mysql
     replicas: 1
     selector:
       matchLabels:
         app: mysql
     template:
       metadata:
         labels:
           app: mysql
       spec:
         containers:
         - name: mysql
           image: mysql:8.0
           ports:
           - containerPort: 3306
           env:
           - name: MYSQL_ROOT_PASSWORD
             valueFrom:
               secretKeyRef:
                 name: mysql-secret
                 key: root-password
           - name: MYSQL_DATABASE
             value: Jamanas
           volumeMounts:
           - name: mysql-storage
             mountPath: /var/lib/mysql
     volumeClaimTemplates:
     - metadata:
         name: mysql-storage
       spec:
         accessModes: ["ReadWriteOnce"]
         resources:
           requests:
             storage: 10Gi
   ```

   **Service Registry Deployment:**
   ```yaml
   apiVersion: apps/v1
   kind: Deployment
   metadata:
     name: eureka-registry
   spec:
     replicas: 1
     selector:
       matchLabels:
         app: eureka
     template:
       metadata:
         labels:
           app: eureka
       spec:
         containers:
         - name: eureka
           image: jamanas/service-registry:1.0.0
           ports:
           - containerPort: 8761
           env:
           - name: EUREKA_INSTANCE_HOSTNAME
             value: eureka-service
   ```

   **API Gateway Deployment:**
   ```yaml
   apiVersion: apps/v1
   kind: Deployment
   metadata:
     name: api-gateway
   spec:
     replicas: 3
     selector:
       matchLabels:
         app: api-gateway
     template:
       metadata:
         labels:
           app: api-gateway
       spec:
         containers:
         - name: gateway
           image: jamanas/api-gateway:1.0.0
           ports:
           - containerPort: 8080
   ```

2. **Create secrets for sensitive data**
   ```bash
   kubectl create secret generic mysql-secret \
     --from-literal=root-password=your-password
   kubectl create secret generic jwt-secret \
     --from-literal=jwt-secret=your-jwt-secret
   ```

3. **Apply configurations**
   ```bash
   kubectl apply -f k8s/
   ```

4. **Verify deployment**
   ```bash
   kubectl get deployments
   kubectl get pods
   kubectl logs -f deployment/eureka-registry
   ```

5. **Expose services**
   ```bash
   kubectl expose deployment api-gateway --type=LoadBalancer --port=80 --target-port=8080
   kubectl expose deployment angular-frontend --type=LoadBalancer --port=80 --target-port=4200
   ```

---

## AWS Deployment

### Option 1: Using EC2

1. **Launch EC2 instances**
   - Instance type: t3.medium or larger
   - OS: Ubuntu 22.04 LTS
   - Security group: Open ports 80, 443, 3306, 8080, 8761

2. **Install required software**
   ```bash
   sudo apt update && sudo apt upgrade -y
   sudo apt install -y openjdk-17-jdk-headless mysql-server nodejs npm
   sudo snap install docker docker-compose
   ```

3. **Clone and deploy**
   ```bash
   git clone <repository-url>
   cd eCommerce-JamanasFood
   docker-compose up -d
   ```

### Option 2: Using RDS for MySQL

1. **Create RDS MySQL instance**
   - Engine: MySQL 8.0
   - Instance class: db.t3.micro
   - Storage: 20 GB SSD

2. **Create database**
   ```bash
   mysql -h <RDS-ENDPOINT> -u admin -p < database/setup.sql
   ```

3. **Update connection strings** in microservices
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://<RDS-ENDPOINT>:3306/Jamanas
   ```

### Option 3: Using ECS (Elastic Container Service)

1. **Create ECR repositories**
   ```bash
   aws ecr create-repository --repository-name jamanas-product-service
   aws ecr create-repository --repository-name jamanas-user-service
   # ... repeat for other services
   ```

2. **Push images**
   ```bash
   docker tag jamanas-product-service:1.0.0 <account>.dkr.ecr.<region>.amazonaws.com/jamanas-product-service:1.0.0
   docker push <account>.dkr.ecr.<region>.amazonaws.com/jamanas-product-service:1.0.0
   ```

3. **Create ECS clusters and services** using AWS Console or CLI

---

## Production Considerations

### 1. Security
- [ ] Enable HTTPS/TLS for all services
- [ ] Implement API authentication (OAuth 2.0)
- [ ] Use environment variables for sensitive data
- [ ] Implement rate limiting and DDoS protection
- [ ] Regular security audits and penetration testing
- [ ] SSL certificates from Let's Encrypt or AWS ACM

### 2. Monitoring & Logging
- [ ] Set up centralized logging (ELK, CloudWatch)
- [ ] Implement application monitoring (Prometheus, Grafana)
- [ ] Configure alerts for critical errors
- [ ] Monitor database performance
- [ ] Implement distributed tracing (Jaeger)

### 3. Backup & Disaster Recovery
- [ ] Regular MySQL backups
- [ ] Implement backup retention policies
- [ ] Test disaster recovery procedures
- [ ] Maintain redundancy for critical services

### 4. Performance Optimization
- [ ] Enable caching (Redis)
- [ ] Implement CDN for static assets
- [ ] Database query optimization
- [ ] Connection pooling
- [ ] Load balancing across instances

### 5. Database Optimization
- [ ] Create appropriate indexes
- [ ] Monitor slow queries
- [ ] Implement query caching
- [ ] Regular maintenance and optimization

### 6. Code Quality
- [ ] Implement CI/CD pipeline (Jenkins, GitHub Actions)
- [ ] Automated testing (Unit, Integration, E2E)
- [ ] Code reviews and quality gates
- [ ] SonarQube for code analysis

### 7. Scaling
- [ ] Horizontal scaling for microservices
- [ ] Auto-scaling policies based on load
- [ ] Database read replicas
- [ ] Message queuing for async operations

---

## Monitoring Commands

### Docker
```bash
docker-compose logs -f <service-name>
docker stats
docker-compose ps
```

### Kubernetes
```bash
kubectl get pods
kubectl logs -f pod/<pod-name>
kubectl describe pod <pod-name>
kubectl port-forward service/<service-name> 8080:8080
```

### MySQL
```sql
SELECT * FROM mysql.slow_log;
SHOW PROCESSLIST;
SHOW STATUS LIKE 'Threads%';
```

---

## Rollback Procedures

### Docker
```bash
docker-compose down
docker-compose up -d  # Previous version from image
```

### Kubernetes
```bash
kubectl rollout undo deployment/<service-name>
kubectl rollout history deployment/<service-name>
```

---

## Cost Optimization

1. Use reserved instances for predictable workloads
2. Implement auto-scaling to avoid over-provisioning
3. Use managed services (RDS, ECR) instead of self-managed
4. Monitor and optimize resource usage
5. Implement caching to reduce database load
6. Use CDN for static content distribution

---

## Deployment Checklist

- [ ] Database backed up
- [ ] Environment variables configured
- [ ] SSL certificates installed
- [ ] Monitoring systems enabled
- [ ] Load balancer configured
- [ ] Health checks configured
- [ ] Auto-scaling policies set
- [ ] Logging and alerting enabled
- [ ] Firewall rules configured
- [ ] DNS records updated
- [ ] Backups tested
- [ ] Disaster recovery plan documented

---

## Support & Troubleshooting

For common issues:
1. Check logs: `docker-compose logs <service>`
2. Verify network connectivity: `ping <service>`
3. Check database connection: `mysql -h <host> -u <user> -p`
4. Test API endpoints: `curl http://localhost:8080/api/products`

---

**Last Updated**: 2024
**Version**: 1.0.0
