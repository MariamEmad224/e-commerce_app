
  class ProductsModel {
  int? id;
  num? price;
  num? oldPrice;
  num? discount;
  String? image;
  String? name;
  String? description;
  List<String>? images;
  bool? inFavorites;
  bool? inCart;

  ProductsModel (
  {this.id,
  this.price,
  this.oldPrice,
  this.discount,
  this.image,
  this.name,
  this.description,
  this.images,
  this.inFavorites,
  this.inCart});

  ProductsModel .fromJson(Map<String, dynamic> json) {
  id = json['id'];
  price = json['price'];
  oldPrice = json['old_price'];
  discount = json['discount'];
  image = json['image'];
  name = json['name'];
  description = json['description'];
  images = json['images'].cast<String>();
  inFavorites = json['in_favorites'];
  inCart = json['in_cart'];
  }

  Map<String, dynamic> toJson() {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = this.id;
  data['price'] = this.price;
  data['old_price'] = this.oldPrice;
  data['discount'] = this.discount;
  data['image'] = this.image;
  data['name'] = this.name;
  data['description'] = this.description;
  data['images'] = this.images;
  data['in_favorites'] = this.inFavorites;
  data['in_cart'] = this.inCart;
  return data;
  }
  }