# USAHMAAZ API Documentation

## Base URL
```
Development: http://localhost:3000/api
Production: https://api.usahmaaz.com/api
```

## Authentication

### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "userName": "string",
  "email": "string",
  "password": "string",
  "firstName": "string",
  "lastName": "string",
  "phoneNumber": "string"
}

Response: 201 Created
{
  "success": true,
  "message": "User registered successfully",
  "user": {
    "id": "string",
    "userName": "string",
    "email": "string",
    "firstName": "string",
    "lastName": "string"
  },
  "token": "string"
}
```

### Login
```http
POST /auth/login
Content-Type: application/json

{
  "email": "string",
  "password": "string"
}

Response: 200 OK
{
  "success": true,
  "token": "string",
  "user": {
    "id": "string",
    "userName": "string",
    "email": "string"
  }
}
```

### Get Profile
```http
GET /auth/profile
Authorization: Bearer {token}

Response: 200 OK
{
  "success": true,
  "user": {
    "id": "string",
    "userName": "string",
    "email": "string",
    "firstName": "string",
    "lastName": "string",
    "phoneNumber": "string",
    "profilePicture": "string"
  }
}
```

### Update Profile
```http
PUT /auth/profile
Authorization: Bearer {token}
Content-Type: application/json

{
  "firstName": "string",
  "lastName": "string",
  "phoneNumber": "string",
  "profilePicture": "string"
}

Response: 200 OK
{
  "success": true,
  "message": "Profile updated successfully",
  "user": { ... }
}
```

---

## Products

### Get All Products
```http
GET /products?page=1&limit=20&category=string&brand=string&sort=price

Response: 200 OK
{
  "success": true,
  "products": [
    {
      "id": "string",
      "name": "string",
      "description": "string",
      "price": number,
      "salePrice": number,
      "stock": number,
      "images": ["string"],
      "category": "string",
      "brand": {
        "id": "string",
        "name": "string"
      },
      "attributes": [
        {
          "name": "string",
          "values": ["string"]
        }
      ]
    }
  ],
  "pagination": {
    "currentPage": number,
    "totalPages": number,
    "totalItems": number
  }
}
```

### Get Product by ID
```http
GET /products/{id}

Response: 200 OK
{
  "success": true,
  "product": { ... }
}
```

### Search Products
```http
GET /products/search?q=searchTerm

Response: 200 OK
{
  "success": true,
  "products": [ ... ]
}
```

---

## Brands

### Get All Brands
```http
GET /brands

Response: 200 OK
{
  "success": true,
  "brands": [
    {
      "id": "string",
      "name": "string",
      "createdAt": "string",
      "updatedAt": "string"
    }
  ]
}
```

### Create Brand (Admin)
```http
POST /brands
Authorization: Bearer {admin-token}
Content-Type: application/json

{
  "brandName": "string"
}

Response: 201 Created
{
  "success": true,
  "message": "Brand created successfully",
  "brand": { ... }
}
```

---

## Cart

### Get Cart
```http
GET /cart
Authorization: Bearer {token}

Response: 200 OK
{
  "success": true,
  "cart": {
    "items": [
      {
        "product": { ... },
        "quantity": number,
        "selectedAttributes": { ... }
      }
    ],
    "totalPrice": number
  }
}
```

### Add to Cart
```http
POST /cart
Authorization: Bearer {token}
Content-Type: application/json

{
  "productId": "string",
  "quantity": number,
  "selectedAttributes": {
    "size": "string",
    "color": "string"
  }
}

Response: 200 OK
{
  "success": true,
  "message": "Product added to cart"
}
```

### Update Cart Item
```http
PUT /cart/{itemId}
Authorization: Bearer {token}
Content-Type: application/json

{
  "quantity": number
}

Response: 200 OK
{
  "success": true,
  "message": "Cart updated"
}
```

### Remove from Cart
```http
DELETE /cart/{itemId}
Authorization: Bearer {token}

Response: 200 OK
{
  "success": true,
  "message": "Item removed from cart"
}
```

---

## Orders

### Create Order
```http
POST /orders
Authorization: Bearer {token}
Content-Type: application/json

{
  "items": [
    {
      "productId": "string",
      "quantity": number,
      "price": number
    }
  ],
  "shippingAddress": {
    "name": "string",
    "phoneNumber": "string",
    "street": "string",
    "city": "string",
    "state": "string",
    "postalCode": "string",
    "country": "string"
  },
  "paymentMethod": "string"
}

Response: 201 Created
{
  "success": true,
  "message": "Order created successfully",
  "order": {
    "id": "string",
    "orderNumber": "string",
    "status": "pending",
    "totalAmount": number
  }
}
```

### Get User Orders
```http
GET /orders
Authorization: Bearer {token}

Response: 200 OK
{
  "success": true,
  "orders": [ ... ]
}
```

### Get Order by ID
```http
GET /orders/{id}
Authorization: Bearer {token}

Response: 200 OK
{
  "success": true,
  "order": { ... }
}
```

---

## Admin

### Admin Login
```http
POST /admin/login
Content-Type: application/json

{
  "email": "string",
  "password": "string"
}

Response: 200 OK
{
  "success": true,
  "token": "string",
  "user": {
    "id": "string",
    "email": "string",
    "role": "admin"
  }
}
```

### Create Product (Admin)
```http
POST /admin/products
Authorization: Bearer {admin-token}
Content-Type: application/json

{
  "name": "string",
  "description": "string",
  "price": number,
  "salePrice": number,
  "stock": number,
  "images": ["string"],
  "category": "string",
  "brandId": "string",
  "attributes": [ ... ]
}

Response: 201 Created
{
  "success": true,
  "message": "Product created successfully",
  "product": { ... }
}
```

### Update Product (Admin)
```http
PUT /admin/products/{id}
Authorization: Bearer {admin-token}
Content-Type: application/json

{
  "name": "string",
  "price": number,
  ...
}

Response: 200 OK
{
  "success": true,
  "message": "Product updated successfully"
}
```

### Delete Product (Admin)
```http
DELETE /admin/products/{id}
Authorization: Bearer {admin-token}

Response: 200 OK
{
  "success": true,
  "message": "Product deleted successfully"
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "success": false,
  "message": "Invalid request data",
  "errors": [ ... ]
}
```

### 401 Unauthorized
```json
{
  "success": false,
  "message": "Authentication required"
}
```

### 403 Forbidden
```json
{
  "success": false,
  "message": "Access denied"
}
```

### 404 Not Found
```json
{
  "success": false,
  "message": "Resource not found"
}
```

### 500 Internal Server Error
```json
{
  "success": false,
  "message": "Internal server error"
}
```

---

## Rate Limiting
- 100 requests per minute per IP
- 1000 requests per hour per user

## Pagination
- Default page size: 20
- Maximum page size: 100
- Use `page` and `limit` query parameters

## Sorting
- Use `sort` query parameter
- Format: `field:order` (e.g., `price:asc`, `createdAt:desc`)

## Filtering
- Use query parameters matching field names
- Example: `/products?category=electronics&brand=nike`

---

**Last Updated:** December 5, 2025
