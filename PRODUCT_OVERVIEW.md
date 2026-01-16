# GoDeal - Product Functionality Overview

## 🎯 What is GoDeal?

GoDeal is a **location-based ticket marketplace** that connects people who want to sell event tickets they can't use with buyers looking for last-minute deals nearby.

Think: "I can't attend the Coldplay concert tomorrow - let me sell these tickets to someone near the venue."

---

## 👥 User Types

### Sellers
People with unused event tickets (concerts, sports, movies, theater) who want to recover their money.

### Buyers  
People looking for event tickets at potentially discounted prices in their area.

---

## 🔑 Core Features

### 1. Location-Based Discovery
- Buyers search for tickets within a specific radius (e.g., 25km)
- Listings are sorted by distance (nearest first)
- Sellers set how far their listing should be visible (radius targeting)

### 2. Privacy-First Contact Exchange
**Before Interest Acceptance:**
- Buyer sees: Event details, price, distance
- Seller sees: Anonymous interest notification

**After Seller Accepts:**
- Both parties see: Name + Phone number
- They arrange the exchange offline

### 3. Subscription-Based Access

#### For Sellers
- **Free**: 1 listing/month
- **₹99/month**: 10 listings/month  
- **₹499/month**: Unlimited listings

#### For Buyers
- **Free**: 10 interests/month
- **₹100/month**: 50 interests/month
- **₹299/month**: Unlimited interests

### 4. Time-Sensitive Listings
- Listings auto-expire after the event date
- Sellers set custom expiry times
- No more clutter after events pass

---

## 📱 Key User Flows

### Seller Flow

1. **Create Account** → Choose "Seller" or "Both" role
2. **Create Listing**
   - Select category (concert, sports, etc.)
   - Enter event details & price
   - Set location & visibility radius
   - Upload ticket image (optional)
3. **Receive Interest Notifications**
   - See who's interested (anonymous initially)
   - Read buyer's message
4. **Accept/Reject Interests**
   - Accept → Both get contact details
   - Complete transaction offline

### Buyer Flow

1. **Create Account** → Choose "Buyer" or "Both" role
2. **Search Listings**
   - App uses current location
   - Filter by category, distance
   - See price, event details, distance
3. **Show Interest**
   - Click "I'm interested"
   - Add optional message
4. **Wait for Seller**
   - Get notification when accepted
   - See seller's contact details
   - Arrange meetup

---

## 🎨 UX Considerations

### Must-Have Elements

#### Home Screen (Buyer)
- Location permission prompt (critical)
- Search radius slider
- Category filters (concert, sports, etc.)
- Listing cards showing:
  - Event name & image
  - Price (with strikethrough on original price if discounted)
  - Distance badge ("2.3 km away")
  - Time until event ("Tomorrow, 7 PM")

#### Listing Creation (Seller)
- Simple form with validation
- Map preview of visibility radius
- Photo upload for ticket verification
- Quota indicator ("3/10 listings used")

#### Interest Management
- **For Sellers**: Inbox with pending interests
- **For Buyers**: "My Interests" with status tracking
- Push notifications for new events

#### Subscription Screen
- Clear plan comparison table
- Current usage stats
- Upgrade/downgrade buttons
- "Quota exceeded" warnings

### Privacy & Safety

#### Before Contact Reveal
- Show only: Event, price, distance
- No personal information visible
- "Anonymous user is interested" message

#### After Contact Reveal
- Show: First name + Phone only
- "Contact shared" timestamp
- Safety tips modal:
  - Meet in public places
  - Verify ticket authenticity
  - Complete payment after verification

### Empty States

1. **No Listings Nearby**
   - "No tickets found within 25km"
   - "Try increasing search radius" button
   
2. **Quota Exceeded**
   - "You've used all 10 interests this month"
   - "Upgrade to send more" CTA

3. **No Interests Yet**
   - Seller: "Your listing is live! We'll notify you when someone's interested"
   - Buyer: "Browse listings to find tickets"

---

## 🔔 Notifications

### Critical Notifications
1. **New Interest Received** (Seller)
   - "Someone's interested in your Coldplay tickets!"
   
2. **Interest Accepted** (Buyer)
   - "Great news! Seller accepted your interest"
   - Shows contact details
   
3. **Listing Expiring Soon** (Seller)
   - "Your listing expires in 2 hours"

### Nice-to-Have
- Price drop alerts (for saved listings)
- New listings in favorite categories
- Monthly quota reset reminder

---

## 🎭 User Personas

### Persona 1: College Student Seller
**Riya, 21, Mumbai**
- Bought Diljit Dosanjh concert tickets
- Got exam scheduled same day
- Wants to recover ₹3000 quickly
- Needs simple, fast listing process

### Persona 2: Working Professional Buyer
**Arnav, 28, Bangalore**
- Loves live music but hates paying full price
- Checks app for last-minute deals
- Willing to travel 10-15km for good deals
- Values safety & ticket authenticity

### Persona 3: Regular Seller (Power User)
**Karan, 35, Delhi**
- Works in event industry
- Often gets comp tickets he can't use
- Subscribed to Pro plan
- Lists 15-20 tickets/month

---

## 🚀 Key Differentiators

1. **Location-First**: Unlike general marketplaces, focuses on proximity
2. **Privacy**: No contact info shared until both parties agree
3. **Time-Sensitive**: Auto-expires = always fresh listings
4. **Fair Pricing**: Subscription prevents spam, not per-transaction fees
5. **Local Focus**: Perfect for Indian events (IPL, concerts, etc.)

---

## 📊 Success Metrics (For UX)

### User Engagement
- Listings created per user
- Interest acceptance rate
- Time from listing to first interest
- Search radius preference distribution

### Conversion
- Free to paid subscription rate
- Quota exceeded → upgrade rate
- Interest sent → contact reveal rate

### Retention
- Weekly active users
- Repeat listings (seller)
- Repeat searches (buyer)

---

## 🎯 MVP vs Future Features

### MVP (What we have now)
✅ Location-based search  
✅ Listing creation with quota  
✅ Interest system with contact reveal  
✅ Subscription management  
✅ Push notifications (basic)  

### Future Enhancements
🔮 In-app chat (before contact reveal)  
🔮 Ticket image verification (AI)  
🔮 Escrow payments  
🔮 Seller ratings & reviews  
🔮 "Verified Seller" badges  
🔮 Price suggestions based on market  
🔮 Social sharing of listings  

---

## 💡 Design Principles

1. **Speed**: User should create listing in <60 seconds
2. **Trust**: Clear safety messaging & verification cues
3. **Clarity**: Quota/limits shown upfront, no surprises
4. **Local**: Distance always prominent, maps integrated
5. **Mobile-First**: 95% of users will be on mobile

---

**This document should help your UX designer understand the complete user journey and design accordingly!** 🎨
