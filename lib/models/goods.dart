enum GoodsStatus {
  available,
  sold,
  reserved,
  deleted,
}

enum GoodsCategory {
  electronics,
  fashion,
  beauty,
  books,
  sports,
  home,
  toys,
  other,
}

class Goods {
  final String id;
  final String title;
  final String description;
  final double price;
  final List<String> imageUrls;
  final GoodsCategory category;
  final GoodsStatus status;
  final String sellerId;
  final String? buyerId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? location;
  final double? latitude;
  final double? longitude;
  final bool isNegotiable;
  final List<String> tags;

  Goods({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrls,
    required this.category,
    required this.status,
    required this.sellerId,
    this.buyerId,
    required this.createdAt,
    required this.updatedAt,
    this.location,
    this.latitude,
    this.longitude,
    this.isNegotiable = false,
    this.tags = const [],
  });

  factory Goods.fromJson(Map<String, dynamic> json) {
    return Goods(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] ?? 0.0).toDouble(),
      imageUrls: List<String>.from(json['image_urls'] ?? []),
      category: GoodsCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => GoodsCategory.other,
      ),
      status: GoodsStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => GoodsStatus.available,
      ),
      sellerId: json['seller_id'],
      buyerId: json['buyer_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      location: json['location'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      isNegotiable: json['is_negotiable'] ?? false,
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'image_urls': imageUrls,
      'category': category.name,
      'status': status.name,
      'seller_id': sellerId,
      'buyer_id': buyerId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'is_negotiable': isNegotiable,
      'tags': tags,
    };
  }

  Goods copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    List<String>? imageUrls,
    GoodsCategory? category,
    GoodsStatus? status,
    String? sellerId,
    String? buyerId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? location,
    double? latitude,
    double? longitude,
    bool? isNegotiable,
    List<String>? tags,
  }) {
    return Goods(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrls: imageUrls ?? this.imageUrls,
      category: category ?? this.category,
      status: status ?? this.status,
      sellerId: sellerId ?? this.sellerId,
      buyerId: buyerId ?? this.buyerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      tags: tags ?? this.tags,
    );
  }

  String get categoryDisplayName {
    switch (category) {
      case GoodsCategory.electronics:
        return '전자제품';
      case GoodsCategory.fashion:
        return '패션';
      case GoodsCategory.beauty:
        return '뷰티';
      case GoodsCategory.books:
        return '도서';
      case GoodsCategory.sports:
        return '스포츠';
      case GoodsCategory.home:
        return '홈/인테리어';
      case GoodsCategory.toys:
        return '완구/취미';
      case GoodsCategory.other:
        return '기타';
    }
  }

  String get statusDisplayName {
    switch (status) {
      case GoodsStatus.available:
        return '판매중';
      case GoodsStatus.sold:
        return '판매완료';
      case GoodsStatus.reserved:
        return '예약중';
      case GoodsStatus.deleted:
        return '삭제됨';
    }
  }
}
