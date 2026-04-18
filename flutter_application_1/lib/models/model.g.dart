// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SaveproductAdapter extends TypeAdapter<Saveproduct> {
  @override
  final int typeId = 0;

  @override
  Saveproduct read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Saveproduct(
      image: fields[1] as String,
      name: fields[2] as String,
      price: fields[3] as String,
      uid: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Saveproduct obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.price);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SaveproductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WishlistProductAdapter extends TypeAdapter<WishlistProduct> {
  @override
  final int typeId = 1;

  @override
  WishlistProduct read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WishlistProduct(
      image: fields[1] as String,
      name: fields[2] as String,
      price: fields[3] as String,
      uid: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, WishlistProduct obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.price);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WishlistProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CartitemsAdapter extends TypeAdapter<Cartitems> {
  @override
  final int typeId = 2;

  @override
  Cartitems read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Cartitems(
      image: fields[1] as String,
      name: fields[2] as String,
      price: fields[3] as String,
      quantity: fields[4] as int,
      uid: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Cartitems obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.image)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.quantity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartitemsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AdminsideAdapter extends TypeAdapter<Adminside> {
  @override
  final int typeId = 3;

  @override
  Adminside read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Adminside(
      image: fields[0] as String,
      name: fields[1] as String,
      name2: fields[2] as String,
      price: fields[3] as String,
      uid: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Adminside obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.image)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.name2)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.uid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminsideAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PersonAdapter extends TypeAdapter<Person> {
  @override
  final int typeId = 4;

  @override
  Person read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Person(
      name: fields[1] as String,
      email: fields[2] as String,
      password: fields[3] as String,
      uid: fields[0] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Person obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.password);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
