import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'book_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 0)
class BookModel {
  @HiveField(0)
  final List<Items> items;

  BookModel({required this.items});

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);
  Map<String, dynamic> toJson() => _$BookModelToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 1)
class Items {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final VolumeInfo volumeInfo;

  Items({required this.id, required this.volumeInfo});

  factory Items.fromJson(Map<String, dynamic> json) => _$ItemsFromJson(json);
  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 2)
class VolumeInfo {
  @HiveField(0)
  final String? title;
  @HiveField(1)
  final List<String>? authors;
  @HiveField(2)
  final num? averageRating;
  @HiveField(3)
  final ImageLinks? imageLinks;

  VolumeInfo({
    required this.title,
    required this.averageRating,
    required this.authors,
    required this.imageLinks,
  });

  factory VolumeInfo.fromJson(Map<String, dynamic> json) =>
      _$VolumeInfoFromJson(json);
  Map<String, dynamic> toJson() => _$VolumeInfoToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 3)
class ImageLinks {
  @HiveField(0)
  final String? thumbnail;

  ImageLinks({required this.thumbnail});

  factory ImageLinks.fromJson(Map<String, dynamic> json) =>
      _$ImageLinksFromJson(json);
  Map<String, dynamic> toJson() => _$ImageLinksToJson(this);
}
