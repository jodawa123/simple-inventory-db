# 🌱 Simple Vegetation Inventory Database

A lightweight MySQL database system for tracking plant products, suppliers, stock levels, and inventory movements.

---

## 📋 Overview

This project provides a complete relational database schema for tracking flowers, house plants, seedlings, herbs, and other vegetation products.  
It’s designed for small to medium-sized nurseries, plant shops, or garden suppliers.

---

## 🗄️ Database Schema

### Tables Structure

- **categories** – Groups of vegetation products (Flowers, House Plants, Seedlings, etc.)
- **suppliers** – Vendor information with contact details (farmers, nurseries, wholesalers)
- **products** – Product master data with descriptions, pricing, and SKU codes
- **inventory** – Current stock levels and minimum reorder thresholds
- **transactions** – Historical record of all IN/OUT stock movements (purchases, sales, adjustments)

### Relationships

- `categories (1) ←→ (Many) products`  
- `suppliers (1) ←→ (Many) products`  
- `products (1) ←→ (1) inventory`  
- `products (1) ←→ (Many) transactions`

---

## 🚀 Quick Start

### 1️⃣ Clone the Repository
```bash
git clone https://github.com/yourusername/simple-inventory-db.git
cd simple-inventory-db
