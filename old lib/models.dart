
// ════════════════════════════════════════════════════════════════════════════════
// 👤 USER MODEL - Admin Authentication
// ════════════════════════════════════════════════════════════════════════════════

class UserModel {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String role; // 'admin'
  final bool isActive;
  final String createdAt;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.role = 'admin',
    this.isActive = true,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'password': password,
    'role': role,
    'is_active': isActive ? 1 : 0,
    'created_at': createdAt,
  };

  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
    id: m['id'],
    name: m['name'],
    email: m['email'],
    phone: m['phone'],
    password: m['password'],
    role: m['role'] ?? 'admin',
    isActive: (m['is_active'] ?? 1) == 1,
    createdAt: m['created_at'],
  );

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? password,
    String? role,
    bool? isActive,
  }) =>
      UserModel(
        id: id,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        password: password ?? this.password,
        role: role ?? this.role,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt,
      );

  @override
  String toString() => 'UserModel(id: $id, name: $name, email: $email, role: $role)';
}

// ==================== PRODUCT MODEL ====================
class ProductModel {
  final int? id;
  final String name;
  final String nameKh;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final int categoryId;
  final int stock;
  final double rating;
  final int reviewCount;
  final bool isActive;
  final String createdAt;

  ProductModel({
    this.id,
    required this.name,
    required this.nameKh,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.categoryId,
    this.stock = 100,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isActive = true,
    required this.createdAt,
  });

  double get discount => originalPrice != null
      ? ((originalPrice! - price) / originalPrice! * 100).roundToDouble()
      : 0;

  bool get isLowStock => stock < 10;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'name_kh': nameKh,
        'description': description,
        'price': price,
        'original_price': originalPrice,
        'image_url': imageUrl,
        'category_id': categoryId,
        'stock': stock,
        'rating': rating,
        'review_count': reviewCount,
        'is_active': isActive ? 1 : 0,
        'created_at': createdAt,
      };
//Factory គឺជា Constructor ពិសេសមួយដែល "មានខួរក្បាលអាចគិត គណនា ឬកែច្នៃទិន្នន័យជាមុនសិន រួចទើបហុច Object ដែលត្រឹមត្រូវត្រឡប់មកវិញ"។
// Function សម្អាត Data from Map => Clean ProductModel 

  factory ProductModel.fromMap(Map<String, dynamic> m) => ProductModel(
        id: m['id'],
        name: m['name'],
        nameKh: m['name_kh'],
        description: m['description'] ?? '',
        price: (m['price'] as num).toDouble(),
        originalPrice: m['original_price'] != null
            ? (m['original_price'] as num).toDouble()
            : null,
        imageUrl: m['image_url'],
        categoryId: m['category_id'] ?? 1,
        stock: m['stock'] ?? 100,
        rating: (m['rating'] ?? 0.0).toDouble(),
        reviewCount: m['review_count'] ?? 0,
        isActive: (m['is_active'] ?? 1) == 1,
        createdAt: m['created_at'],
      );
//copyWith មកគឺដើម្បី "ចំណេញពេល និងសុវត្ថិភាពទិន្នន័យ"។ 
//ពេលយើងចង់កែប្រែព័ត៌មានទំនិញតែ ១ ឬ ២ មុខ 
//យើងមិនបាច់ទៅអង្គុយសរសេរដំឡើង ProductModel សារជាថ្មីតាំងពីដើមរហូតដល់ចប់នោះទេ គឺគ្រាន់តែហៅ copyWith រួចបោះតែប្រអប់ណាដែលចង់ដូរទៅជាការស្រេច។
  ProductModel copyWith({
    String? name,
    String? nameKh,
    String? description,
    double? price,
    double? originalPrice,
    String? imageUrl,
    int? categoryId,
    int? stock,
    double? rating,
    int? reviewCount,
    bool? isActive,
  }) =>
      ProductModel(
        id: id,
        name: name ?? this.name,
        nameKh: nameKh ?? this.nameKh,
        description: description ?? this.description,
        price: price ?? this.price,
        originalPrice: originalPrice ?? this.originalPrice,
        imageUrl: imageUrl ?? this.imageUrl,
        categoryId: categoryId ?? this.categoryId,
        stock: stock ?? this.stock,
        rating: rating ?? this.rating,
        reviewCount: reviewCount ?? this.reviewCount,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt,
      );
}

// ==================== CATEGORY MODEL ====================
class CategoryModel {
  final int? id;
  final String name;
  final String nameKh;
  final String icon;
  final String type; // 'shop' | 'food'
  final bool isActive;

  CategoryModel({
    this.id,
    required this.name,
    required this.nameKh,
    required this.icon,
    required this.type,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'name_kh': nameKh,
        'icon': icon,
        'type': type,
        'is_active': isActive ? 1 : 0,
      };

  factory CategoryModel.fromMap(Map<String, dynamic> m) => CategoryModel(
        id: m['id'],
        name: m['name'],
        nameKh: m['name_kh'],
        icon: m['icon'],
        type: m['type'],
        isActive: (m['is_active'] ?? 1) == 1,
      );

  CategoryModel copyWith({
    String? name,
    String? nameKh,
    String? icon,
    String? type,
    bool? isActive,
  }) =>
      CategoryModel(
        id: id,
        name: name ?? this.name,
        nameKh: nameKh ?? this.nameKh,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        isActive: isActive ?? this.isActive,
      );
}


// ==================== CART ITEM MODEL ====================
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}

// ==================== ORDER MODEL ====================
class OrderModel {
  final int? id;
  final int? userId;
  final String orderNumber;
  final String type; // 'shop' | 'taxi'
  final double totalAmount;
  final String status; // pending | confirmed | on_way | delivered | cancelled
  final String? address;
  final String? notes;
  final String? imageUrl;
  final String createdAt;
  final List<OrderItemModel> items;

  OrderModel({
    this.id,
    this.userId,
    required this.orderNumber,
    required this.type,
    required this.totalAmount,
    this.status = 'pending',
    this.address,
    this.notes,
    this.imageUrl,
    required this.createdAt,
    this.items = const [],
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'order_number': orderNumber,
        'type': type,
        'total_amount': totalAmount,
        'status': status,
        'address': address,
        'notes': notes,
        'image_url': imageUrl,
        'created_at': createdAt,
      };

  factory OrderModel.fromMap(Map<String, dynamic> m) => OrderModel(
        id: m['id'],
        userId: m['user_id'] as int?,
        orderNumber: m['order_number'],
        type: m['type'],
        totalAmount: (m['total_amount'] as num).toDouble(),
        status: m['status'] ?? 'pending',
        address: m['address'],
        notes: m['notes'],
        imageUrl: m['image_url'],
        createdAt: m['created_at'],
      );

  OrderModel copyWith({
    int? id,
    int? userId,
    String? orderNumber,
    String? type,
    double? totalAmount,
    String? status,
    String? address,
    String? notes,
    String? imageUrl,
    String? createdAt,
    List<OrderItemModel>? items,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      orderNumber: orderNumber ?? this.orderNumber,
      type: type ?? this.type,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      items: items ?? this.items,
    );
  }
}

class OrderItemModel {
  final int? id;
  final int orderId;
  final int productId;
  final String productName;
  final double quantity;
  final double price;

  OrderItemModel({
    this.id,
    required this.orderId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'order_id': orderId,
        'product_id': productId,
        'product_name': productName,
        'quantity': quantity,
        'price': price,
      };

  factory OrderItemModel.fromMap(Map<String, dynamic> m) => OrderItemModel(
        id: m['id'],
        orderId: m['order_id'],
        productId: m['product_id'],
        productName: m['product_name'],
        quantity: (m['quantity'] as num).toDouble(),
        price: (m['price'] as num).toDouble(),
      );
}

// ==================== STOCK IN MODEL (ការទិញចូលស្តុកពីអ្នកផ្គត់ផ្គង់) ====================
class StockInModel {
  final int? id;
  final String supplierName;
  final String? referenceNo;
  final double totalCost;
  final String? notes;
  final String? imageUrl;
  final String status;
  final String createdAt;

  StockInModel({
    this.id,
    required this.supplierName,
    this.referenceNo,
    this.totalCost = 0,
    this.notes,
    this.imageUrl,
    this.status = 'waiting',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'supplier_name': supplierName,
        'reference_no': referenceNo,
        'total_cost': totalCost,
        'notes': notes,
        'image_url': imageUrl,
        'status': status,
        'created_at': createdAt,
      };

  factory StockInModel.fromMap(Map<String, dynamic> m) => StockInModel(
        id: m['id'],
        supplierName: m['supplier_name'],
        referenceNo: m['reference_no'],
        totalCost: (m['total_cost'] ?? 0).toDouble(),
        notes: m['notes'],
        imageUrl: m['image_url'],
        status: m['status'] ?? 'waiting',
        createdAt: m['created_at'],
      );

  StockInModel copyWith({
    int? id,
    String? supplierName,
    String? referenceNo,
    double? totalCost,
    String? notes,
    String? imageUrl,
    String? status,
    String? createdAt,
  }) {
    return StockInModel(
      id: id ?? this.id,
      supplierName: supplierName ?? this.supplierName,
      referenceNo: referenceNo ?? this.referenceNo,
      totalCost: totalCost ?? this.totalCost,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StockInItemModel {
  final int? id;
  final int stockInId;
  final int productId;
  final String productName;
  final int quantity;
  final double costPrice;

  StockInItemModel({
    this.id,
    required this.stockInId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.costPrice,
  });

  double get subtotal => quantity * costPrice;

  Map<String, dynamic> toMap() => {
        'id': id,
        'stock_in_id': stockInId,
        'product_id': productId,
        'product_name': productName,
        'quantity': quantity,
        'cost_price': costPrice,
      };

  factory StockInItemModel.fromMap(Map<String, dynamic> m) => StockInItemModel(
        id: m['id'],
        stockInId: m['stock_in_id'],
        productId: m['product_id'],
        productName: m['product_name'],
        quantity: m['quantity'],
        costPrice: (m['cost_price'] as num).toDouble(),
      );
}
