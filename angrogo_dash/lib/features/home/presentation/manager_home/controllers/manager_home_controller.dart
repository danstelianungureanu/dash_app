import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:data/data.dart';

class ManagerHomeController extends GetxController {
  final UserController userController = Get.find<UserController>();

  // Supabase service
  SupabaseService? _supabaseService;

  // Reactive variables for categories and products
  final RxList<CategoryEntity> categories = <CategoryEntity>[].obs;
  final RxList<ProductEntity> products = <ProductEntity>[].obs;
  final RxString selectedCategoryId = ''.obs;
  final RxBool isLoadingCategories = false.obs;
  final RxBool isLoadingProducts = false.obs;
  final RxBool isInitialized = false.obs;
  final RxBool isInitializing = false.obs;
  final RxString initializationError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Delay initialization to ensure Flutter is fully ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeSupabase();
    });
  }

  /// Initialize Supabase service with retry logic
  Future<void> _initializeSupabase() async {
    if (isInitializing.value) {
      return; // Prevent multiple initialization attempts
    }

    try {
      isInitializing.value = true;
      initializationError.value = '';

      // Wait a bit to ensure Flutter is fully initialized
      await Future.delayed(const Duration(milliseconds: 500));

      _supabaseService = SupabaseService();
      await _supabaseService!.initialize();

      // Verify service is ready
      if (_supabaseService!.isInitialized) {
        isInitialized.value = true;

        if (kDebugMode) {
          print('🔍 DEBUG: Supabase service verified as initialized');
        }

        // Load initial data
        await loadCategories();
      } else {
        throw Exception('Service initialization verification failed');
      }

      if (kDebugMode) {
        print('🔍 DEBUG: Supabase initialized successfully');
      }
    } catch (e) {
      isInitialized.value = false;
      initializationError.value = e.toString();

      if (kDebugMode) {
        print('🔍 DEBUG: Supabase initialization failed: $e');
      }

      // Don't show snackbar immediately on app start
      // Only show if user tries to interact with the page
      if (Get.context != null && Get.isDialogOpen == false) {
        Get.snackbar(
          'Initialization Error',
          'Failed to initialize Supabase. Please restart the app.',
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
          duration: const Duration(seconds: 5),
        );
      }

      // Retry initialization after a delay
      Future.delayed(const Duration(seconds: 3), () {
        if (!isInitialized.value && !isInitializing.value) {
          if (kDebugMode) {
            print('🔍 DEBUG: Retrying Supabase initialization...');
          }
          _initializeSupabase();
        }
      });
    } finally {
      isInitializing.value = false;
    }
  }

  /// Retry initialization manually
  Future<void> retryInitialization() async {
    if (kDebugMode) {
      print('🔍 DEBUG: Manual retry of Supabase initialization');
    }
    await _initializeSupabase();
  }

  /// Load categories
  Future<void> loadCategories() async {
    if (!isInitialized.value || _supabaseService == null) {
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Cannot load categories - not initialized or service is null',
        );
      }
      return;
    }

    try {
      isLoadingCategories.value = true;
      final categoriesList = await _supabaseService!.getCategories();

      if (kDebugMode) {
        print(
          '🔍 DEBUG: Raw categories from service: ${categoriesList.length}',
        );
        print('🔍 DEBUG: Categories details:');
        for (int i = 0; i < categoriesList.length; i++) {
          final cat = categoriesList[i];
          print(
            '  ${i + 1}. ID: ${cat.id}, Name: "${cat.name}", Description: "${cat.description}"',
          );
        }
      }

      categories.value = categoriesList;

      if (kDebugMode) {
        print(
          '🔍 DEBUG: Loaded ${categoriesList.length} categories into controller',
        );
      }

      // Select first category by default if available
      if (categories.isNotEmpty && selectedCategoryId.isEmpty) {
        selectedCategoryId.value = categories.first.id.toString();
        if (kDebugMode) {
          print(
            '🔍 DEBUG: Selected first category: ${categories.first.name} (ID: ${categories.first.id})',
          );
        }
        await loadProductsByCategory(selectedCategoryId.value);
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error loading categories: $e');
      }

      Get.snackbar(
        'Error Loading Categories',
        'Failed to load categories: $e',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoadingCategories.value = false;
    }
  }

  /// Load products by category
  Future<void> loadProductsByCategory(String categoryId) async {
    if (!isInitialized.value ||
        _supabaseService == null ||
        categoryId.isEmpty) {
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Cannot load products - not initialized, service is null, or categoryId is empty',
        );
        print('🔍 DEBUG: isInitialized: ${isInitialized.value}');
        print('🔍 DEBUG: _supabaseService: ${_supabaseService != null}');
        print('🔍 DEBUG: categoryId: "$categoryId"');
      }
      return;
    }

    try {
      isLoadingProducts.value = true;
      selectedCategoryId.value = categoryId;

      if (kDebugMode) {
        print('🔍 DEBUG: Loading products for category ID: "$categoryId"');
        print(
          '🔍 DEBUG: Selected category ID set to: "${selectedCategoryId.value}"',
        );
      }

      final productsList = await _supabaseService!.getProductsByCategory(
        categoryId,
      );

      if (kDebugMode) {
        print(
          '🔍 DEBUG: Products returned from service: ${productsList.length}',
        );
        if (productsList.isNotEmpty) {
          print(
            '🔍 DEBUG: First product: ${productsList.first.name} (Category ID: ${productsList.first.categoryId})',
          );
        } else {
          print('🔍 DEBUG: No products returned from service');
        }
      }

      products.value = productsList;

      if (kDebugMode) {
        print(
          '🔍 DEBUG: Loaded ${productsList.length} products for category $categoryId',
        );
        print('🔍 DEBUG: Products in controller: ${products.length}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error loading products by category: $e');
        print('🔍 DEBUG: Error stack trace: ${StackTrace.current}');
      }

      Get.snackbar(
        'Error Loading Products',
        'Failed to load products: $e',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoadingProducts.value = false;
    }
  }

  /// Select category and trigger refresh
  Future<void> selectCategory(String categoryId) async {
    if (kDebugMode) {
      print('🔍 DEBUG: Selecting category: $categoryId');
    }

    if (categoryId.isEmpty) {
      await loadAllProducts();
    } else {
      await loadProductsByCategory(categoryId);
    }

    if (kDebugMode) {
      print('🔍 DEBUG: Category selection completed - products updated');
    }
  }

  /// Load all products
  Future<void> loadAllProducts() async {
    if (!isInitialized.value || _supabaseService == null) {
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Cannot load all products - not initialized or service is null',
        );
      }
      return;
    }

    try {
      isLoadingProducts.value = true;
      selectedCategoryId.value = '';

      final productsList = await _supabaseService!.getProducts();
      products.value = productsList;

      if (kDebugMode) {
        print('🔍 DEBUG: Loaded ${productsList.length} total products');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error loading all products: $e');
      }

      Get.snackbar(
        'Error Loading Products',
        'Failed to load all products: $e',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoadingProducts.value = false;
    }
  }

  /// Search products
  Future<void> searchProducts(String query) async {
    if (!isInitialized.value ||
        _supabaseService == null ||
        query.trim().isEmpty) {
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Cannot search products - not initialized, service is null, or query is empty',
        );
      }
      return;
    }

    try {
      isLoadingProducts.value = true;

      // Pass the selected category ID to filter search results
      final searchResults = await _supabaseService!.searchProducts(
        query.trim(),
        categoryId: selectedCategoryId.value,
      );

      products.value = searchResults;

      if (kDebugMode) {
        print(
          '🔍 DEBUG: Search returned ${searchResults.length} products for query: "$query" in category: ${selectedCategoryId.value.isEmpty ? "All Categories" : selectedCategoryId.value}',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error searching products: $e');
      }

      Get.snackbar(
        'Search Error',
        'Failed to search products: $e',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    } finally {
      isLoadingProducts.value = false;
    }
  }

  /// Get selected category name
  String get selectedCategoryName {
    if (selectedCategoryId.isEmpty) return 'All Categories';
    final category = categories.firstWhereOrNull(
      (c) => c.id.toString() == selectedCategoryId.value,
    );
    return category?.name ?? 'Unknown Category';
  }

  /// Get category by ID
  CategoryEntity? getCategoryById(String id) {
    try {
      final intId = int.tryParse(id);
      if (intId == null) return null;
      return categories.firstWhere((category) => category.id == intId);
    } catch (e) {
      return null;
    }
  }

  /// Refresh all data
  Future<void> refreshData() async {
    if (!isInitialized.value || _supabaseService == null) {
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Cannot refresh data - not initialized or service is null',
        );
      }
      // Try to reinitialize if not initialized
      await _initializeSupabase();
      return;
    }

    try {
      await loadCategories();
      if (selectedCategoryId.isNotEmpty) {
        await loadProductsByCategory(selectedCategoryId.value);
      } else {
        await loadAllProducts();
      }

      Get.snackbar(
        'Data Refreshed',
        'Categories and products have been updated',
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
      );
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error refreshing data: $e');
      }

      Get.snackbar(
        'Refresh Error',
        'Failed to refresh data: $e',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  /// Get product statistics
  Map<String, dynamic> getProductStats() {
    return {
      'totalProducts': products.length,
      'totalCategories': categories.length,
      'selectedCategory': selectedCategoryName,
      'productsInCategory': selectedCategoryId.isEmpty
          ? products.length
          : products
                .where((p) => p.categoryId == selectedCategoryId.value)
                .length,
    };
  }

  /// Check if service is ready
  bool get isServiceReady => isInitialized.value && _supabaseService != null;

  @override
  void onClose() {
    // Clean up resources if needed
    super.onClose();
  }
}
