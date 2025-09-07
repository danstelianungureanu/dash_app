# Data Layer - Categories and Products

Acest layer conține entitățile pentru categorii și produse, implementate cu Freezed și conectate la Supabase.

## 🏗️ **Entități implementate**

### **CategoryEntity**
- **Câmpuri**: id, name, description, imageUrl, slug, isActive, sortOrder, parentCategoryId, createdAt, updatedAt, productCount
- **Factory**: `CategoryEntity.fromSupabase()` pentru conversia din Supabase
- **Extension**: `toSupabase()` pentru conversia în format Supabase

### **ProductEntity**
- **Câmpuri**: id, name, description, categoryId, price, imageUrl, imageUrls, sku, barcode, isActive, inStock, stockQuantity, rating, reviewCount, brand, model, specifications, attributes, createdAt, updatedAt, slug, discountPercentage, originalPrice
- **Factory**: `ProductEntity.fromSupabase()` pentru conversia din Supabase
- **Extension**: `toSupabase()` pentru conversia în format Supabase

## 🔧 **Servicii implementate**

### **SupabaseService**
- **Singleton pattern** pentru conexiunea la Supabase
- **Metode pentru categorii**: getCategories(), getCategoryById()
- **Metode pentru produse**: getProducts(), getProductsByCategory(), getProductById(), searchProducts(), getProductsWithFilters()
- **Configurare automată** din `common/secrets/app_secrets.dart`

## 📋 **Configurare Supabase**

### **Tabelele necesare:**

#### **categories**
```sql
CREATE TABLE categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  image_url TEXT,
  slug TEXT UNIQUE,
  is_active BOOLEAN DEFAULT true,
  sort_order INTEGER DEFAULT 0,
  parent_category_id UUID REFERENCES categories(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  product_count INTEGER DEFAULT 0
);
```

#### **products**
```sql
CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  category_id UUID REFERENCES categories(id) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  image_url TEXT,
  image_urls TEXT[],
  sku TEXT UNIQUE,
  barcode TEXT,
  is_active BOOLEAN DEFAULT true,
  in_stock BOOLEAN DEFAULT false,
  stock_quantity INTEGER DEFAULT 0,
  rating DECIMAL(3,2) DEFAULT 0,
  review_count INTEGER DEFAULT 0,
  brand TEXT,
  model TEXT,
  specifications JSONB,
  attributes JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  slug TEXT UNIQUE,
  discount_percentage DECIMAL(5,2) DEFAULT 0,
  original_price DECIMAL(10,2)
);
```

## 🚀 **Generarea codului Freezed**

### **1. Instalează dependințele:**
```bash
cd data
flutter pub get
```

### **2. Generează codul Freezed:**
```bash
# Generează toate fișierele
flutter packages pub run build_runner build

# Sau pentru watch mode (generează automat la modificări)
flutter packages pub run build_runner watch
```

### **3. Verifică că s-au generat:**
- `lib/entities/category_entity.freezed.dart`
- `lib/entities/category_entity.g.dart`
- `lib/entities/product_entity.freezed.dart`
- `lib/entities/product_entity.g.dart`

## 📱 **Utilizare în aplicație**

### **1. Inițializare Supabase:**
```dart
final supabaseService = SupabaseService();
await supabaseService.initialize();
```

### **2. Obținerea categoriilor:**
```dart
final categories = await supabaseService.getCategories();
```

### **3. Obținerea produselor:**
```dart
final products = await supabaseService.getProducts();
final categoryProducts = await supabaseService.getProductsByCategory('category-id');
```

### **4. Căutarea produselor:**
```dart
final searchResults = await supabaseService.searchProducts('query');
```

### **5. Filtrarea avansată:**
```dart
final filteredProducts = await supabaseService.getProductsWithFilters(
  categoryId: 'category-id',
  minPrice: 10.0,
  maxPrice: 100.0,
  inStock: true,
  minRating: 4.0,
);
```

## 🔐 **Configurare securitate**

### **RLS (Row Level Security) pentru Supabase:**
```sql
-- Enable RLS
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Policies pentru categorii (citire publică)
CREATE POLICY "Categories are viewable by everyone" ON categories
  FOR SELECT USING (is_active = true);

-- Policies pentru produse (citire publică)
CREATE POLICY "Products are viewable by everyone" ON products
  FOR SELECT USING (is_active = true);
```

## 🎯 **Beneficii implementate**

1. **Type Safety** - Entități cu tipuri definite clar
2. **Immutability** - Obiecte immutable cu Freezed
3. **JSON Serialization** - Conversie automată JSON ↔ Dart
4. **Supabase Integration** - Conectare directă la baza de date
5. **Query Optimization** - Filtrare și sortare eficientă
6. **Error Handling** - Gestionarea erorilor cu excepții
7. **Extensibility** - Ușor de extins cu noi câmpuri

## 🔮 **Extensii viitoare**

- **Caching local** cu ObjectBox sau Hive
- **Offline support** cu sincronizare
- **Real-time updates** cu Supabase subscriptions
- **Image handling** cu upload la Supabase Storage
- **Analytics** și tracking-ul utilizării
- **Multi-language support** pentru nume și descrieri
