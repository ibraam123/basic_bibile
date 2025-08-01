import 'package:json_annotation/json_annotation.dart';

part 'bibile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BibleResponse {
  final String reference;
  final List<Verse> verses;
  final String text;

  BibleResponse({
    required this.reference,
    required this.verses,
    required this.text,
  });

  factory BibleResponse.fromJson(Map<String, dynamic> json) =>
      _$BibleResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BibleResponseToJson(this);
}

@JsonSerializable()
class Verse {
  @JsonKey(name: 'book_id')
  final String bookId;

  @JsonKey(name: 'book_name')
  final String bookName;

  final int chapter;
  final int verse;
  final String text;

  Verse({
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    required this.text,
  });

  factory Verse.fromJson(Map<String, dynamic> json) => _$VerseFromJson(json);
  Map<String, dynamic> toJson() => _$VerseToJson(this);
}
