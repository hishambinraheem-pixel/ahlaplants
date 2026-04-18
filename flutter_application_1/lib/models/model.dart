import 'package:hive/hive.dart';
part 'model.g.dart';

@HiveType(typeId: 0)
class Saveproduct {
  @HiveField(0)
  int uid;
  @HiveField(1)
  String image;
  @HiveField(2)
  String name;
  @HiveField(3)
  String price;
  Saveproduct({
    required this.image,
    required this.name,
    required this.price,
    required this.uid,
  });
}

@HiveType(typeId: 1)
class WishlistProduct {
  @HiveField(0)
  int uid;
  @HiveField(1)
  String image;
  @HiveField(2)
  String name;
  @HiveField(3)
  String price;
  WishlistProduct({
    required this.image,
    required this.name,
    required this.price,
    required this.uid,
  });
}

@HiveType(typeId: 2)
class Cartitems {
  @HiveField(0)
  int uid;
  @HiveField(1)
  String image;
  @HiveField(2)
  String name;
  @HiveField(3)
  String price;
  @HiveField(4)
  int quantity;

  Cartitems({
    required this.image,
    required this.name,
    required this.price,
    this.quantity = 1,
    required this.uid,
  });
}

@HiveType(typeId: 3)
class Adminside {
  @HiveField(0)
  String image;
  @HiveField(1)
  String name;
  @HiveField(2)
  String name2;
  @HiveField(3)
  String price;
  @HiveField(4)
  int uid;

  Adminside({
    required this.image,
    required this.name,
    required this.name2,
    required this.price,
    required this.uid,
  });
}

@HiveType(typeId: 4)
class Person {
  @HiveField(0)
  int uid;
  @HiveField(1)
  String name;
  @HiveField(2)
  String email;
  @HiveField(3)
  String password;

  Person({
    required this.name,
    required this.email,
    required this.password,
    required this.uid,
  });
}
