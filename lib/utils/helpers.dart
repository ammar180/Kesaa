import './pocketbase.dart';
String decodeImageUrl(String collectionName, String recordId,
        String imageId) =>
    '${pb_url}/api/files/$collectionName/$recordId/$imageId';
