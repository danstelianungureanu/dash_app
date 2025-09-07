import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:angrogo_dash/features/home/presentation/manager_home/controllers/manager_home_controller.dart';
import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:angrogo_dash/core/widgets/smart_refresh_wrapper.dart';

class StockPage extends StatefulWidget {
  const StockPage({super.key});

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  final UserController userController = Get.find<UserController>();
  late final ManagerHomeController managerController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    managerController = Get.put(ManagerHomeController());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPallete.backgroundColor,
      appBar: AppBar(
        title: const Text('Stock Management'),
        backgroundColor: AppPallete.primaryColor,
        foregroundColor: AppPallete.whiteColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SmartRefreshWrapper(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              _buildWelcomeSection(),
              const SizedBox(height: 24),

              // Categories and Search
              _buildCategoriesAndSearch(),
              const SizedBox(height: 16),

              // Products List
              _buildProductsList(),
            ],
          ),
        ),
      ),
    );
  }

  /// Build welcome section with user info
  Widget _buildWelcomeSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppPallete.primaryColor.withValues(alpha: 0.1),
            AppPallete.secondaryColor.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppPallete.borderColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppPallete.primaryColor,
                child: Icon(
                  Icons.person,
                  size: 30,
                  color: AppPallete.whiteColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, ${userController.userName.isNotEmpty ? userController.userName : 'Manager'}!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppPallete.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Manage your inventory and stock levels',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppPallete.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppPallete.successColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppPallete.successColor.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, size: 8, color: AppPallete.successColor),
                const SizedBox(width: 6),
                Text(
                  'Session Active',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppPallete.successColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build categories dropdown and search bar
  Widget _buildCategoriesAndSearch() {
    return Obx(() {
      // Show initialization error if Supabase failed to initialize
      if (managerController.initializationError.isNotEmpty) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppPallete.errorColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppPallete.errorColor.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              Icon(Icons.error_outline, size: 48, color: AppPallete.errorColor),
              const SizedBox(height: 16),
              Text(
                'Supabase Connection Error',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppPallete.errorColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Failed to connect to the database. Please check your internet connection and try again.',
                style: TextStyle(fontSize: 14, color: AppPallete.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => managerController.retryInitialization(),
                    icon: Icon(Icons.refresh, color: AppPallete.whiteColor),
                    label: Text(
                      'Retry Connection',
                      style: TextStyle(color: AppPallete.whiteColor),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppPallete.errorColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => managerController.refreshData(),
                    icon: Icon(Icons.refresh, color: AppPallete.whiteColor),
                    label: Text(
                      'Refresh Data',
                      style: TextStyle(color: AppPallete.whiteColor),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppPallete.primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }

      // Show loading state if still initializing
      if (managerController.isInitializing.value) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppPallete.infoColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppPallete.infoColor.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppPallete.infoColor,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Initializing Supabase...',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppPallete.infoColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Please wait while we connect to the database.',
                style: TextStyle(fontSize: 14, color: AppPallete.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }

      // Show categories and search when ready
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Categories & Products',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppPallete.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppPallete.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppPallete.borderColor),
                  ),
                  child: DropdownButton<String>(
                    value: managerController.selectedCategoryId.value.isEmpty
                        ? null
                        : managerController.selectedCategoryId.value,
                    hint: Text(
                      'Select Category',
                      style: TextStyle(color: AppPallete.textSecondary),
                    ),
                    isExpanded: true,
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem<String>(
                        value: '',
                        child: Row(
                          children: [
                            Icon(
                              Icons.all_inclusive,
                              color: AppPallete.primaryColor,
                            ),
                            const SizedBox(width: 8),
                            Text('All Categories'),
                          ],
                        ),
                      ),
                      ...managerController.categories.map((category) {
                        return DropdownMenuItem<String>(
                          value: category.id.toString(),
                          child: Row(
                            children: [
                              Icon(
                                Icons.folder,
                                color: AppPallete.secondaryColor,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  category.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                    onChanged: (String? categoryId) {
                      if (categoryId != null) {
                        managerController.selectCategory(categoryId);
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppPallete.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppPallete.borderColor),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      hintStyle: TextStyle(color: AppPallete.textSecondary),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppPallete.textSecondary,
                        size: 20,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          Icons.arrow_right_rounded,
                          color: AppPallete.textSecondary,
                          size: 40,
                        ),
                        onPressed: () async {
                          final query = _searchController.text.trim();
                          if (query.isNotEmpty) {
                            await managerController.searchProducts(query);
                            _searchController.clear();
                          }
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 0,
                      ),
                      isDense: true,
                    ),
                    onSubmitted: (query) async {
                      if (query.trim().isNotEmpty) {
                        await managerController.searchProducts(query);
                        _searchController.clear();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  /// Build products list
  Widget _buildProductsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Products',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppPallete.textPrimary,
              ),
            ),
            Obx(
              () => Text(
                '${managerController.products.length} products',
                style: TextStyle(fontSize: 14, color: AppPallete.textSecondary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() {
          if (managerController.isLoadingProducts.value) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppPallete.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading products...',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppPallete.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          if (managerController.products.isEmpty) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: AppPallete.cardBackground.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppPallete.borderColor.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 48,
                    color: AppPallete.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No products found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppPallete.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Try selecting a different category or search for products.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppPallete.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: managerController.products.length,
            itemBuilder: (context, index) {
              final product = managerController.products[index];
              final category = managerController.getCategoryById(
                product.categoryId,
              );
              return _buildProductCard(product, category);
            },
          );
        }),
      ],
    );
  }

  /// Build individual product card
  Widget _buildProductCard(dynamic product, dynamic category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppPallete.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppPallete.borderColor.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppPallete.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppPallete.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppPallete.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppPallete.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  category?.name ?? 'Unknown Category',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppPallete.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildProductInfo(
                  icon: Icons.attach_money,
                  label: 'Price',
                  value:
                      '${product.pricePerUnit.toStringAsFixed(2)} RON/${product.unit}',
                  color: AppPallete.successColor,
                ),
              ),
              Expanded(
                child: _buildProductInfo(
                  icon: Icons.inventory_2,
                  label: 'Stock',
                  value: '${product.quantityAvailable} ${product.unit}',
                  color: product.inStock
                      ? AppPallete.successColor
                      : AppPallete.errorColor,
                ),
              ),
              Expanded(
                child: _buildProductInfo(
                  icon: Icons.discount,
                  label: 'Discount',
                  value: '${product.discountPercentage.toStringAsFixed(1)}%',
                  color: AppPallete.warningColor,
                ),
              ),
            ],
          ),
          if (product.brand != null || product.sku != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                if (product.brand != null) ...[
                  Expanded(
                    child: _buildProductInfo(
                      icon: Icons.branding_watermark,
                      label: 'Brand',
                      value: product.brand,
                      color: AppPallete.infoColor,
                    ),
                  ),
                ],
                if (product.sku != null) ...[
                  if (product.brand != null) const SizedBox(width: 16),
                  Expanded(
                    child: _buildProductInfo(
                      icon: Icons.qr_code,
                      label: 'SKU',
                      value: product.sku,
                      color: AppPallete.infoColor,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Build product info item
  Widget _buildProductInfo({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: AppPallete.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppPallete.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
