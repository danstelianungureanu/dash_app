import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:common/secrets/app_secrets.dart';
import '../entities/category_entity.dart';
import '../entities/product_entity.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  SupabaseClient? _client;
  bool _isInitialized = false;

  /// Inițializează clientul Supabase
  Future<void> initialize() async {
    try {
      if (kDebugMode) {
        print('🔍 DEBUG: Initializing Supabase...');
        print('🔍 DEBUG: Base URL: ${AppSecrets.baseUrl}');
        print('🔍 DEBUG: API Key length: ${AppSecrets.apiKey.length}');
      }

      // Verifică dacă Supabase este deja inițializat
      try {
        final existingClient = Supabase.instance.client;
        if (existingClient != null) {
          if (kDebugMode) {
            print('🔍 DEBUG: Supabase already initialized, reusing client');
          }
          _client = existingClient;
          _isInitialized = true;
          return;
        }
      } catch (e) {
        if (kDebugMode) {
          print('🔍 DEBUG: No existing Supabase instance found: $e');
        }
      }

      // Inițializează Supabase doar dacă nu este deja inițializat
      try {
        await Supabase.initialize(
          url: AppSecrets.baseUrl,
          anonKey: AppSecrets.apiKey,
          debug: kDebugMode,
        );
      } catch (e) {
        if (e.toString().contains('already initialized')) {
          if (kDebugMode) {
            print('🔍 DEBUG: Supabase was already initialized, continuing...');
          }
        } else {
          rethrow;
        }
      }

      _client = Supabase.instance.client;
      _isInitialized = true;

      if (kDebugMode) {
        print('🔍 DEBUG: Supabase initialized successfully');
        print('🔍 DEBUG: Client created: ${_client != null}');
      }

      // Testează conexiunea
      await _testConnection();
    } catch (e) {
      _isInitialized = false;
      if (kDebugMode) {
        print('🔍 DEBUG: Supabase initialization failed: $e');
        print('🔍 DEBUG: Error type: ${e.runtimeType}');
      }
      throw Exception('Failed to initialize Supabase: $e');
    }
  }

  /// Testează conexiunea la baza de date
  Future<void> _testConnection() async {
    try {
      if (kDebugMode) {
        print('🔍 DEBUG: Testing database connection...');
      }

      // Încearcă să faci o cerere simplă pentru a testa conexiunea
      final response =
          await _client!.from('categories').select('count').limit(1);

      if (kDebugMode) {
        print('🔍 DEBUG: Connection test successful');
        print('🔍 DEBUG: Response type: ${response.runtimeType}');
        print('🔍 DEBUG: Categories table exists and is accessible');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Connection test failed: $e');
        print('🔍 DEBUG: Categories table might not exist or be accessible');
      }
      throw Exception('Database connection test failed: $e');
    }
  }

  /// Verifică dacă serviciul este inițializat
  bool get isInitialized => _isInitialized && _client != null;

  /// Obține SupabaseClient
  SupabaseClient get client {
    if (!isInitialized) {
      throw Exception(
          'SupabaseService not initialized. Call initialize() first.');
    }
    return _client!;
  }

  /// Obține toate categoriile
  Future<List<CategoryEntity>> getCategories() async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching categories from table: categories');
        print('🔍 DEBUG: Query: from("categories").select().order("id")');
      }

      final response = await _client!.from('categories').select().order('id');

      if (kDebugMode) {
        print('🔍 DEBUG: Categories response: ${response.runtimeType}');
        print(
            '🔍 DEBUG: Categories count: ${response is List ? response.length : 'not a list'}');

        // Log first few items to see the structure
        if (response is List && response.isNotEmpty) {
          print('🔍 DEBUG: First category item: ${response.first}');
          print(
              '🔍 DEBUG: First category keys: ${response.first.keys.toList()}');
        }
      }

      if (response is List) {
        final categories =
            response.map((json) => CategoryEntity.fromSupabase(json)).toList();

        if (kDebugMode) {
          print('🔍 DEBUG: Parsed ${categories.length} categories');
          print(
              '🔍 DEBUG: Category IDs: ${categories.map((c) => c.id).toList()}');
        }

        return categories;
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Response is not a list: ${response.runtimeType}');
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching categories: $e');
        print('🔍 DEBUG: Error type: ${e.runtimeType}');
      }
      throw Exception('Failed to fetch categories: $e');
    }
  }

  /// Obține o categorie după ID
  Future<CategoryEntity?> getCategoryById(String id) async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching category by ID: $id');
      }

      // Convert string id to int for the query
      final idInt = int.tryParse(id);
      if (idInt == null) {
        if (kDebugMode) {
          print('🔍 DEBUG: Invalid category ID format: $id');
        }
        return null;
      }

      final response =
          await _client!.from('categories').select().eq('id', idInt).single();

      if (kDebugMode) {
        print('🔍 DEBUG: Category response: ${response.runtimeType}');
      }

      return CategoryEntity.fromSupabase(response);
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching category by ID: $e');
      }
      throw Exception('Failed to fetch category: $e');
    }
  }

  /// Obține toate produsele
  Future<List<ProductEntity>> getProducts() async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching products...');
      }

      final response = await _client!
          .from('products')
          .select()
          .order('id', ascending: false);

      if (kDebugMode) {
        print('🔍 DEBUG: Products response: ${response.runtimeType}');
        print(
            '🔍 DEBUG: Products count: ${response is List ? response.length : 'not a list'}');
      }

      if (response is List) {
        final products =
            response.map((json) => ProductEntity.fromSupabase(json)).toList();

        if (kDebugMode) {
          print('🔍 DEBUG: Parsed ${products.length} products');
        }

        return products;
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Response is not a list: ${response.runtimeType}');
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching products: $e');
        print('🔍 DEBUG: Error type: ${e.runtimeType}');
      }
      throw Exception('Failed to fetch products: $e');
    }
  }

  /// Obține produsele dintr-o categorie
  Future<List<ProductEntity>> getProductsByCategory(String categoryId) async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching products by category: $categoryId');
      }

      // Convert string categoryId to int for the query
      final categoryIdInt = int.tryParse(categoryId);
      if (categoryIdInt == null) {
        if (kDebugMode) {
          print('🔍 DEBUG: Invalid category ID format: $categoryId');
        }
        return [];
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Converted category ID to int: $categoryIdInt');
        print(
            '🔍 DEBUG: Query: from("products").select().eq("category_id", $categoryIdInt).order("id", ascending: false)');
      }

      final response = await _client!
          .from('products')
          .select()
          .eq('category_id', categoryIdInt)
          .order('id', ascending: false);

      if (kDebugMode) {
        print(
            '🔍 DEBUG: Products by category response: ${response.runtimeType}');
        print(
            '🔍 DEBUG: Products count: ${response is List ? response.length : 'not a list'}');

        if (response is List && response.isNotEmpty) {
          print('🔍 DEBUG: First product item: ${response.first}');
          print(
              '🔍 DEBUG: First product category_id: ${response.first['category_id']}');
        }
      }

      if (response is List) {
        final products =
            response.map((json) => ProductEntity.fromSupabase(json)).toList();

        if (kDebugMode) {
          print(
              '🔍 DEBUG: Parsed ${products.length} products for category $categoryId');
        }

        return products;
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Response is not a list: ${response.runtimeType}');
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching products by category: $e');
      }
      throw Exception('Failed to fetch products by category: $e');
    }
  }

  /// Obține un produs după ID
  Future<ProductEntity?> getProductById(String id) async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching product by ID: $id');
      }

      // Convert string id to int for the query
      final idInt = int.tryParse(id);
      if (idInt == null) {
        if (kDebugMode) {
          print('🔍 DEBUG: Invalid product ID format: $id');
        }
        return null;
      }

      final response =
          await _client!.from('products').select().eq('id', idInt).single();

      if (kDebugMode) {
        print('🔍 DEBUG: Product response: ${response.runtimeType}');
      }

      return ProductEntity.fromSupabase(response);
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching product by ID: $e');
      }
      throw Exception('Failed to fetch product: $e');
    }
  }

  /// Caută produse
  Future<List<ProductEntity>> searchProducts(String query,
      {String? categoryId}) async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Searching products with query: "$query"');
        if (categoryId != null && categoryId.isNotEmpty) {
          print('🔍 DEBUG: Filtering search by category: $categoryId');
        }
      }

      dynamic queryBuilder = _client!
          .from('products')
          .select()
          .or('name.ilike.%$query%,description.ilike.%$query%');

      // Filter by category if provided
      if (categoryId != null && categoryId.isNotEmpty) {
        final categoryIdInt = int.tryParse(categoryId);
        if (categoryIdInt != null) {
          queryBuilder = queryBuilder.eq('category_id', categoryIdInt);
          if (kDebugMode) {
            print(
                '🔍 DEBUG: Added category filter: category_id = $categoryIdInt');
          }
        }
      }

      final response = await queryBuilder.order('id', ascending: false);

      if (kDebugMode) {
        print('🔍 DEBUG: Search response: ${response.runtimeType}');
        print(
            '🔍 DEBUG: Search results count: ${response is List ? response.length : 'not a list'}');
      }

      if (response is List) {
        final products =
            response.map((json) => ProductEntity.fromSupabase(json)).toList();

        if (kDebugMode) {
          print('🔍 DEBUG: Parsed ${products.length} search results');
        }

        return products;
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Response is not a list: ${response.runtimeType}');
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error searching products: $e');
      }
      throw Exception('Failed to search products: $e');
    }
  }

  /// Obține produse cu filtre
  Future<List<ProductEntity>> getProductsWithFilters({
    String? categoryId,
    double? minPrice,
    double? maxPrice,
    bool? inStock,
    double? minRating,
    String? brand,
    int? limit,
    int? offset,
  }) async {
    try {
      if (!isInitialized) {
        throw Exception('Service not initialized');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Fetching products with filters...');
      }

      dynamic query = _client!.from('products').select();

      if (categoryId != null) {
        final categoryIdInt = int.tryParse(categoryId);
        if (categoryIdInt != null) {
          query = query.eq('category_id', categoryIdInt);
        }
      }

      if (minPrice != null) {
        query = query.gte('price_per_unit', minPrice);
      }

      if (maxPrice != null) {
        query = query.lte('price_per_unit', maxPrice);
      }

      if (inStock != null) {
        query = query.eq('in_stock', inStock);
      }

      if (brand != null) {
        query = query.eq('brand', brand);
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      if (offset != null) {
        query = query.range(offset, offset + (limit ?? 10) - 1);
      }

      final response = await query.order('id', ascending: false);

      if (kDebugMode) {
        print('🔍 DEBUG: Filtered products response: ${response.runtimeType}');
        print(
            '🔍 DEBUG: Filtered products count: ${response is List ? response.length : 'not a list'}');
      }

      if (response is List) {
        final products =
            response.map((json) => ProductEntity.fromSupabase(json)).toList();

        if (kDebugMode) {
          print('🔍 DEBUG: Parsed ${products.length} filtered products');
        }

        return products;
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Response is not a list: ${response.runtimeType}');
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error fetching filtered products: $e');
      }
      throw Exception('Failed to fetch products with filters: $e');
    }
  }

  /// Resetează serviciul
  void reset() {
    _client = null;
    _isInitialized = false;
    if (kDebugMode) {
      print('🔍 DEBUG: SupabaseService reset');
    }
  }
}
