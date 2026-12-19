import 'property_media_model.dart';

enum MediaUploadStatus { local, uploading, uploaded, failed }

class UploadedImageModel {
  const UploadedImageModel({
    required this.id,
    required this.localPath,
    required this.fileName,
    this.uploadStatus = MediaUploadStatus.local,
    this.errorMessage,
    this.remote,
  });

  final String id;
  final String localPath;
  final String fileName;
  final MediaUploadStatus uploadStatus;
  final String? errorMessage;
  final PropertyMediaModel? remote;

  String? get remoteId => remote?.id;
  String? get remoteUrl => remote?.url;
  int? get sortOrder => remote?.sortOrder;
  bool get isPrimary => remote?.isPrimary ?? false;

  UploadedImageModel withUpload(
    MediaUploadStatus status, {
    PropertyMediaModel? result,
    String? errorMessage,
  }) => UploadedImageModel(
    id: id,
    localPath: localPath,
    fileName: fileName,
    uploadStatus: status,
    remote: result ?? remote,
    errorMessage: errorMessage,
  );
}
