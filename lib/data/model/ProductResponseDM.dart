import 'package:e_commerece_online_c13/data/model/CategoryOrBrandResponseDM.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';
import 'package:flutter/foundation.dart';

class ProductResponseDm extends ProductResponseEntity{
  ProductResponseDm({
      super.results,
    super.metadata,
    super.data,
  this.statusMsg,
  this.messaga});

  String?messaga;
  String?statusMsg;

  ProductResponseDm.fromJson(dynamic json) {
    results = json['results'];
    messaga = json['messaga'];
    statusMsg = json['statusMsg'];
    metadata = json['metadata'] != null ? MetadataDM.fromJson(json['metadata']) : null;
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(ProductDM.fromJson(v));
      });
    }
  }


}

class ProductDM extends ProductEntity {
  ProductDM({
    super.sold,
    super.images,
    super.subcategory,
    super.ratingsQuantity,
    super.id,
    super.title,
    super.slug,
    super.description,
    super.quantity,
    super.price,
    super.imageCover,
    super.category,
    super.brand,
    super.ratingsAverage,
    super.createdAt,
    super.updatedAt,
      });

  ProductDM.fromJson(dynamic json) {
    sold = json['sold'];
    images = json['images'] != null ? json['images'].cast<String>() : [];
    if (json['subcategory'] != null) {
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory?.add(SubcategoryDM.fromJson(v));
      });
    }
    ratingsQuantity = json['ratingsQuantity'];
    id = json['_id'];
    title = json['title'];
    slug = json['slug'];
    description = json['description'];
    quantity = json['quantity'];
    price = json['price'];
    imageCover = json['imageCover'];
    category = json['category'] != null ? CategoryOrBrandDM.fromJson(json['category']) : null;
    brand = json['brand'] != null ? CategoryOrBrandDM.fromJson(json['brand']) : null;
    ratingsAverage = json['ratingsAverage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    id = json['id'];
  }



}


class SubcategoryDM extends SubcategoryEntity {
  SubcategoryDM({
    super.id,
    super.name,
    super.slug,
    super.category,});

  SubcategoryDM.fromJson(dynamic json) {
    id = json['_id'];
    name = json['name'];
    slug = json['slug'];
    category = json['category'];
  }


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['name'] = name;
    map['slug'] = slug;
    map['category'] = category;
    return map;
  }

}

class MetadataDM extends MetadataEntity {
  MetadataDM({
    super.currentPage,
    super.numberOfPages,
    super.limit,
    super.nextPage,});

  MetadataDM.fromJson(dynamic json) {
    currentPage = json['currentPage'];
    numberOfPages = json['numberOfPages'];
    limit = json['limit'];
    nextPage = json['nextPage'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['currentPage'] = currentPage;
    map['numberOfPages'] = numberOfPages;
    map['limit'] = limit;
    map['nextPage'] = nextPage;
    return map;
  }

}