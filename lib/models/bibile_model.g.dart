// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bibile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BibleResponse _$BibleResponseFromJson(Map<String, dynamic> json) =>
    BibleResponse(
      reference: json['reference'] as String,
      verses: (json['verses'] as List<dynamic>)
          .map((e) => Verse.fromJson(e as Map<String, dynamic>))
          .toList(),
      text: json['text'] as String,
    );

Map<String, dynamic> _$BibleResponseToJson(BibleResponse instance) =>
    <String, dynamic>{
      'reference': instance.reference,
      'verses': instance.verses.map((e) => e.toJson()).toList(),
      'text': instance.text,
    };

Verse _$VerseFromJson(Map<String, dynamic> json) => Verse(
  bookId: json['book_id'] as String,
  bookName: json['book_name'] as String,
  chapter: (json['chapter'] as num).toInt(),
  verse: (json['verse'] as num).toInt(),
  text: json['text'] as String,
);

Map<String, dynamic> _$VerseToJson(Verse instance) => <String, dynamic>{
  'book_id': instance.bookId,
  'book_name': instance.bookName,
  'chapter': instance.chapter,
  'verse': instance.verse,
  'text': instance.text,
};
