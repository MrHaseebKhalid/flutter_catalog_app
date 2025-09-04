// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_catalog/core/store.dart';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:velocity_x/velocity_x.dart';

class CartModel {
  late CatalogModel _catalog;

  final List<int> _itemIds = [];

  CatalogModel get catalog => _catalog;

  set catalog(CatalogModel newCatalog) {
    _catalog = newCatalog;
  }

  List<Item> get items => _itemIds.map((id) => _catalog.getById(id)).toList();

  // num get totalPrice => items.map((item) => item.price).sum();
  num get totalPrice => items.fold(0, (total, item) => total + item.price);
   
}

class AddMutation extends VxMutation<MyStore> {
  final Item item;
  AddMutation({required this.item});

  @override
  perform() {
    store!.cart._itemIds.add(item.id);
  }
}


class RemoveMutation extends VxMutation<MyStore> {
  final Item item;
  RemoveMutation({required this.item});

  @override
  perform() {
    store!.cart._itemIds.remove(item.id);
  }
}
