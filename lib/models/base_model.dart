import 'package:pocketbase/pocketbase.dart';

abstract class BaseModel {
  final String id;
  final String collectionId;
  final String collectionName;
  final DateTime? created;
  final DateTime? updated;

  const BaseModel({
    this.id = '',
    this.collectionId = '',
    this.collectionName = '',
    this.created,
    this.updated,
  });

  /// Initialize from a PocketBase RecordModel.
  BaseModel.fromRecord(RecordModel record)
      : id = record.id,
        collectionId = record.collectionId,
        collectionName = record.collectionName,
        created = DateTime.tryParse(record.get<String>('created')),
        updated = DateTime.tryParse(record.get<String>('updated'));

  /// JSON methods will be implemented by subclasses.
  Map<String, dynamic> toJson();
}
