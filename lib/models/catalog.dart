// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CatalogModel {
  static List<Item>? items;

  Item getById(int id) => items!.firstWhere((element) => element.id == id);

  Item getByPosition(int pos) => items![pos];
}

class Item {
  final int id;
  final String name;
  final String disc;
  final num price;
  final String color;
  final String image;
  final String explain;

  Item({
    required this.id,
    required this.name,
    required this.disc,
    required this.price,
    required this.color,
    required this.image,
    required this.explain,
  });

  Item copyWith({
    int? id,
    String? name,
    String? disc,
    num? price,
    String? color,
    String? image,
    String? explain,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      disc: disc ?? this.disc,
      price: price ?? this.price,
      color: color ?? this.color,
      image: image ?? this.image,
      explain: explain ?? this.explain,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'disc': disc,
      'price': price,
      'color': color,
      'image': image,
      'explain': explain,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as int,
      name: map['name'] as String,
      disc: map['disc'] as String,
      price: map['price'] as num,
      color: map['color'] as String,
      image: map['image'] as String,
      explain: map['explain'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) =>
      Item.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Item(id: $id, name: $name, disc: $disc, price: $price, color: $color, image: $image , explain: $explain)';
  }

  @override
  bool operator ==(covariant Item other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.disc == disc &&
        other.price == price &&
        other.color == color &&
        other.image == image &&
        other.explain == explain;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        disc.hashCode ^
        price.hashCode ^
        color.hashCode ^
        image.hashCode ^
        explain.hashCode;
  }
}
