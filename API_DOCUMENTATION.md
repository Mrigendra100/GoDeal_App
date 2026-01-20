# GoDeal API Documentation

Complete API reference for the GoDeal ticket marketplace backend.

## Base URL
```
http://localhost:3000/api  (development)
https://your-domain.com/api (production)
```

## Authentication

All authenticated endpoints require a Supabase Bearer token in the Authorization header:

```
Authorization: Bearer <access_token>
```

Get the access token from the login/register response (`session.access_token`). This is a Supabase JWT token.

---

## 📝 Authentication Endpoints

### Register User
Create a new user account.

**Endpoint:** `POST /api/auth/register`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123",
  "name": "John Doe",
  "phone": "9876543210",
  "role": "buyer" // or "seller" or "both"
}
```

**Response:** `201 Created`
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "9876543210",
    "role": "buyer"
  },
  "session": {
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expires_in": 3600,
    "token_type": "bearer"
  }
}
```

> Note: Use `session.access_token` as the Bearer token for authenticated requests.

---

### Login
Authenticate existing user.

**Endpoint:** `POST /api/auth/login`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

**Response:** `200 OK`
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "9876543210",
    "role": "buyer"
  },
  "session": {
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expires_in": 3600,
    "token_type": "bearer"
  }
}
```

> Note: Use `session.access_token` as the Bearer token for authenticated requests.

---

### Get Current User
Get authenticated user's profile.

**Endpoint:** `GET /api/auth/me`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "name": "John Doe",
    "phone": "9876543210",
    "role": "both",
    "avatar_url": null,
    "subscriptions": {
      "seller": {
        "plan": "free",
        "listing_limit": 1,
        "listings_used": 0
      },
      "buyer": {
        "plan": "plus",
        "interest_limit": 50,
        "interests_used": 12
      }
    }
  }
}
```

---

## 💳 Subscription Endpoints

### Get Available Plans
Get all subscription plans.

**Endpoint:** `GET /api/subscriptions/plans`

**Query Parameters:**
- `type` (optional): "buyer" or "seller" to filter plans

**Example:** `GET /api/subscriptions/plans?type=seller`

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "type": "seller",
      "plan": "free",
      "name": "Free Plan",
      "price": 0,
      "listing_limit": 1,
      "features": ["1 listing per month", "Basic visibility", ...]
    },
    {
      "type": "seller",
      "plan": "pro",
      "name": "Pro Plan",
      "price": 499,
      "listing_limit": null,
      "features": ["Unlimited listings", ...]
    }
  ]
}
```

---

### Subscribe to Plan
Create or upgrade subscription.

**Endpoint:** `POST /api/subscriptions/subscribe`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Request Body:**
```json
{
  "type": "seller",
  "plan": "starter",
  "razorpay_payment_id": "pay_xxxxx",
  "razorpay_signature": "signature_xxxxx"
}
```

> **Note:** For free plans, omit payment fields. For paid plans, complete Razorpay payment first.

**Response:** `201 Created`
```json
{
  "success": true,
  "data": {
    "id": "subscription_uuid",
    "type": "seller",
    "plan": "starter",
    "status": "active",
    "listing_limit": 10,
    "listings_used": 0,
    "listings_remaining": 10,
    "start_date": "2026-01-16T00:00:00Z",
    "end_date": "2026-02-15T00:00:00Z"
  }
}
```

---

### Get My Subscription
Get current subscription status.

**Endpoint:** `GET /api/subscriptions/me?type=seller`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Query Parameters:**
- `type` (required): "buyer" or "seller"

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "plan": "starter",
    "status": "active",
    "listing_limit": 10,
    "listings_used": 5,
    "listings_remaining": 5,
    "end_date": "2026-02-15T00:00:00Z"
  }
}
```

---

## 🎫 Listing Endpoints

> **⚠️ IMPORTANT:** All listing endpoints now require authentication. Images are stored in a **private bucket** and returned as **time-limited signed URLs** (valid for 1 hour).

### Get All Categories
Get available event categories for creating listings.

**Endpoint:** `GET /api/listings/categories`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
[
  {
    "id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
    "name": "Concert",
    "slug": "concert",
    "description": "Music concerts and live performances",
    "icon": "🎵",
    "is_active": true,
    "display_order": 1
  },
  {
    "id": "f8c4e1b2-6f1c-4d2a-9e3b-4c5d6e7f8g9h",
    "name": "Sports",
    "slug": "sports",
    "description": "Sports events and matches",
    "icon": "⚽",
    "is_active": true,
    "display_order": 2
  }
]
```

---

### Get Category by ID
Get details of a specific category.

**Endpoint:** `GET /api/listings/categories/:id`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
  "name": "Concert",
  "slug": "concert",
  "description": "Music concerts and live performances",
  "icon": "🎵",
  "is_active": true,
  "display_order": 1
}
```

---

### Get Listings by Category
Get all listings for a specific category.

**Endpoint:** `GET /api/listings/categories/:id/listings`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Query Parameters:**
- `limit` (optional, default: 20): Results per page
- `offset` (optional, default: 0): Pagination offset

**Example:**
```
GET /api/listings/categories/c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d/listings?limit=10&offset=0
```

**Response:** `200 OK`
```json
[
  {
    "id": "listing_uuid",
    "event_name": "Coldplay India Tour 2026",
    "price": 15000,
    "category_id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
    "image_urls": [
      "https://...supabase.co/storage/v1/object/sign/listing-images/.../image_0.jpg?token=xxx&exp=1737500000",
      "https://...supabase.co/storage/v1/object/sign/listing-images/.../image_1.png?token=yyy&exp=1737500000"
    ],
    "seller": {
      "id": "seller_uuid",
      "name": "John Seller"
    },
    "category": {
      "id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
      "name": "Concert",
      "slug": "concert",
      "icon": "🎵"
    },
    "created_at": "2026-01-20T10:00:00Z"
  }
]
```

> **Note:** Signed URLs expire after 1 hour. If displaying images after that time, re-fetch the listing to get fresh signed URLs.

---

### Search Listings
Search for listings based on location.

**Endpoint:** `GET /api/listings`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Query Parameters:**
- `latitude` (required): User's latitude
- `longitude` (required): User's longitude
- `radius_km` (optional, default: 50): Search radius in km
- `search` (optional): Search by event name (case-insensitive, partial match)
- `category` (optional): Filter by category slug (concert, sports, theater, movie, other)
- `limit` (optional, default: 20): Results per page
- `offset` (optional, default: 0): Pagination offset

**Examples:**
```
# Search by location only
GET /api/listings?latitude=28.6139&longitude=77.2090&radius_km=25

# Search by location and event name
GET /api/listings?latitude=28.6139&longitude=77.2090&search=Coldplay

# Search by location, category, and event name
GET /api/listings?latitude=28.6139&longitude=77.2090&category=concert&search=Arijit&limit=10
```

**Response:** `200 OK`
```json
[
  {
    "id": "listing_uuid",
    "seller": {
      "id": "seller_uuid",
      "name": "John Seller"
    },
    "category_id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
    "event_name": "Arijit Singh Live",
    "description": "2 premium tickets",
    "price": 2500,
    "original_price": 3000,
    "quantity": 2,
    "location": {
      "latitude": 28.5494,
      "longitude": 77.2501
    },
    "location_name": "Thyagaraj Stadium, Delhi",
    "radius_km": 10,
    "event_date": "2026-02-20T18:00:00Z",
    "ticket_image_url": "https://...supabase.co/storage/v1/object/sign/listing-images/.../image_0.jpg?token=xxx&exp=1737500000",
    "image_urls": [
      "https://...supabase.co/storage/v1/object/sign/listing-images/.../image_0.jpg?token=xxx&exp=1737500000",
      "https://...supabase.co/storage/v1/object/sign/listing-images/.../image_1.png?token=yyy&exp=1737500000"
    ],
    "status": "active",
    "distance_km": 8.3,
    "created_at": "2026-01-15T10:00:00Z"
  }
]
```

> **Note:** All image URLs are signed URLs that expire after 1 hour. Re-fetch to get fresh URLs if needed.

---

### Get All Listings
Get all active listings without location requirement.

**Endpoint:** `GET /api/listings/all`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Query Parameters:**
- `category` (optional): Filter by category slug (concert, sports, theater, movie, other)
- `limit` (optional, default: 20): Results per page
- `offset` (optional, default: 0): Pagination offset

**Example:**
```
GET /api/listings/all?category=concert&limit=10
```

**Response:** `200 OK`
*(Same structure as Search Listings, but without `distance_km` field)*

> **Note:** Results are sorted by most recent first. This endpoint doesn't require location parameters, making it ideal for browse/explore pages.

---

### Create Listing
Create a new event listing with up to 4 ticket images.

**Endpoint:** `POST /api/listings`

**Headers:**
```
Authorization: Bearer <access_token>
Content-Type: multipart/form-data
```

**Request Body (multipart/form-data):**
- `category_id` (required): UUID of the category (get from `/api/listings/categories`)
- `event_name` (required): Name of the event
- `description` (optional): Description of the tickets
- `price` (required): Selling price
- `original_price` (optional): Original ticket price
- `quantity` (optional, default: 1): Number of tickets
- `latitude` (required): Event latitude
- `longitude` (required): Event longitude
- `location_name` (optional): Venue name
- `radius_km` (optional, default: 5): Search radius
- `event_date` (required): Event date & time (ISO 8601)
- `expires_at` (required): When the listing expires
- `images` (optional): Up to 4 ticket image files (JPG/PNG/WEBP, max 5MB each)

> **⚠️ BREAKING CHANGE:** `category` (enum) has been replaced with `category_id` (UUID). You must first fetch categories and use the category's `id`.

**cURL Example:**
```bash
curl -X POST http://localhost:4001/api/listings \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "images=@/path/to/image1.jpg" \
  -F "images=@/path/to/image2.png" \
  -F "images=@/path/to/image3.webp" \
  -F "category_id=c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d" \
  -F "event_name=Coldplay India Tour" \
  -F "price=15000" \
  -F "latitude=19.076" \
  -F "longitude=72.8777" \
  -F "event_date=2026-03-15T19:00:00Z" \
  -F "expires_at=2026-03-14T18:00:00Z"
```

**Response:** `201 Created`
```json
{
  "id": "listing_uuid",
  "image_urls": [
    "https://...supabase.co/.../listing-images/user-id/listing-id/image_0_1737380000.jpg",
    "https://...supabase.co/.../listing-images/user-id/listing-id/image_1_1737380001.png",
    "https://...supabase.co/.../listing-images/user-id/listing-id/image_2_1737380002.webp"
  ],
  "ticket_image_url": "https://...supabase.co/.../listing-images/user-id/listing-id/image_0_1737380000.jpg"
}
```

> **Notes:**
> - `image_urls`: Array containing all uploaded image URLs
> - `ticket_image_url`: First image URL (for backward compatibility)
> - Images are stored in **private** Supabase Storage under: `listing-images/{userId}/{listingId}/`
> - When fetching listings, images will be returned as signed URLs

**Errors:**
- `403 Quota Exceeded` - User has reached their listing limit
- `400 Bad Request` - Invalid image format, file too large, or too many images (max 4)
- `404 Category Not Found` - Invalid category_id

---

### Get Listing Details
Get full details of a specific listing.

**Endpoint:** `GET /api/listings/:id`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
*(Same structure as search results, but single object with signed URLs)*

---

### Update Listing
Update an existing listing (owner only).

**Endpoint:** `PATCH /api/listings/:id`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Request Body:**
```json
{
  "price": 14000,
  "quantity": 1,
  "status": "active"
}
```

**Response:** `204 No Content`

---

### Delete Listing
Soft delete a listing (owner only).

**Endpoint:** `DELETE /api/listings/:id`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `204 No Content`

---

### Get My Listings
Get all listings created by the authenticated seller.

**Endpoint:** `GET /api/listings/my-listings`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
[
  {
    "id": "listing_uuid",
    "category_id": "c7b3d8e0-5e0b-4b0f-8b3a-3b9f4b3d3b3d",
    "event_name": "Coldplay India Tour 2026",
    "status": "active",
    "image_urls": [
      "https://...supabase.co/storage/v1/object/sign/listing-images/...?token=xxx&exp=1737500000"
    ],
    "interests_count": 5,
    "created_at": "2026-01-20T10:00:00Z"
  }
]
```

> **Note:** All image URLs in listings are signed URLs valid for 1 hour.

---

## 💌 Interest Endpoints

### Create Interest
Express interest in a listing (buyer).

**Endpoint:** `POST /api/interests`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Request Body:**
```json
{
  "listing_id": "listing_uuid",
  "message": "Very interested! Can we negotiate on price?"
}
```

**Response:** `201 Created`
```json
{
  "success": true,
  "data": {
    "id": "interest_uuid"
  }
}
```

**Errors:**
- `403 Quota Exceeded` - User has reached their interest limit
- `409 Duplicate Error` - Already shown interest in this listing

---

### Get Received Interests
Get interests received on seller's listings.

**Endpoint:** `GET /api/interests/received`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "interest_uuid",
      "listing": {
        "id": "listing_uuid",
        "event_name": "Coldplay Concert",
        "price": 15000
      },
      "buyer": {
        "id": "buyer_uuid",
        "name": "Jane Buyer"
      },
      "status": "pending",
      "message": "Very interested!",
      "created_at": "2026-01-16T10:00:00Z",
      "contact_revealed": false
    }
  ]
}
```

---

### Get Sent Interests
Get interests sent by buyer.

**Endpoint:** `GET /api/interests/sent`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": [
    {
      "id": "interest_uuid",
      "listing": {
        "id": "listing_uuid",
        "event_name": "Coldplay Concert",
        "price": 15000
      },
      "status": "accepted",
      "message": "Very interested!",
      "contact_revealed": true,
      "seller_contact": {
        "name": "John Seller",
        "phone": "9876543210"
      }
    }
  ]
}
```

---

### Accept Interest
Accept a buyer's interest and reveal contacts.

**Endpoint:** `POST /api/interests/:id/accept`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "message": "Interest accepted successfully"
  }
}
```

> **Note:** After acceptance, both parties can see each other's contact details when fetching interests.

---

### Reject Interest
Reject a buyer's interest.

**Endpoint:** `POST /api/interests/:id/reject`

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:** `200 OK`
```json
{
  "success": true,
  "data": {
    "message": "Interest rejected successfully"
  }
}
```

---

## 💰 Payment Endpoints

### Razorpay Webhook
Internal endpoint for Razorpay payment confirmations.

**Endpoint:** `POST /api/payments/webhook`

**Headers:**
```
x-razorpay-signature: <signature>
```

> **Note:** This is called automatically by Razorpay. Configure in Razorpay Dashboard.

---

## ❌ Error Responses

All errors follow this format:

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message"
  }
}
```

### Common Error Codes

| Code | Status | Description |
|------|--------|-------------|
| `VALIDATION_ERROR` | 400 | Invalid input data |
| `AUTHENTICATION_ERROR` | 401 | Missing or invalid token |
| `AUTHORIZATION_ERROR` | 403 | Insufficient permissions |
| `QUOTA_EXCEEDED` | 403 | Monthly quota exceeded |
| `NOT_FOUND` | 404 | Resource not found |
| `DUPLICATE_ERROR` | 409 | Resource already exists |
| `PAYMENT_ERROR` | 402 | Payment verification failed |
| `INTERNAL_SERVER_ERROR` | 500 | Server error |

---

## 🔄 Quota System

### Seller Quotas
- Listings reset monthly (30 days from last reset)
- Expired/sold listings still count toward quota
- Upgrade plan for more listings

### Buyer Quotas
- Interests reset monthly (30 days from last reset)
- Withdrawn interests still count
- Upgrade plan for more interests

### Checking Remaining Quota

Use `GET /api/subscriptions/me` to see remaining quota:
```json
{
  "listings_remaining": 7,  // -1 means unlimited
  "interests_remaining": 35
}
```

---

## 📍 Location-Based Search

### How it Works
1. Pass your current latitude/longitude
2. Specify search radius in kilometers
3. Results are sorted by distance (nearest first)
4. Each result includes `distance_km` field

### Tips
- Use device GPS for accurate location
- Start with 25-50km radius for cities
- Increase radius if too few results
- Filter by category for better results

---

## 🔒 Privacy & Security

### Contact Reveal Flow
1. Buyer shows interest (contact hidden)
2. Seller accepts interest
3. Both parties see each other's phone + name
4. Complete transaction offline

### Best Practices
- Never share sensitive payment info in messages
- Meet in public places for ticket exchange
- Verify tickets before payment
- Report suspicious listings

---

## 💡 Integration Examples

### Flutter Example

```dart
// Create listing
final response = await http.post(
  Uri.parse('$baseUrl/api/listings'),
  headers: {
    'Authorization': 'Bearer $accessToken',
    'Content-Type': 'application/json',
  },
  body: jsonEncode({
    'category': 'concert',
    'event_name': 'Arijit Singh Live',
    'price': 2500,
    'latitude': 28.6139,
    'longitude': 77.2090,
    'event_date': '2026-02-20T18:00:00Z',
    'expires_at': '2026-02-19T18:00:00Z',
  }),
);
```

---

**Need help?** Check the [README.md](./README.md) for setup instructions.
