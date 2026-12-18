/// Upload lifecycle state for a selected property image in Step 3.
enum MediaUploadStatus { local, uploading, uploaded, failed }

/// Represents a property image item held in the Add Property flow state.
class UploadedImageModel {
  final String id;
  final String url;
  final String? localPath;
  final String? fileName;
  final String? remoteId;
  final String? remoteUrl;
  final int? sortOrder;
  final bool isPrimary;
  final MediaUploadStatus uploadStatus;
  final String? errorMessage;

  const UploadedImageModel({
    required this.id,
    required this.url,
    this.localPath,
    this.fileName,
    this.remoteId,
    this.remoteUrl,
    this.sortOrder,
    this.isPrimary = false,
    this.uploadStatus = MediaUploadStatus.local,
    this.errorMessage,
  });

  factory UploadedImageModel.fromJson(Map<String, dynamic> json) {
    final rawStatus = json['uploadStatus']?.toString();
    final parsedStatus = MediaUploadStatus.values.firstWhere(
      (e) => e.name == rawStatus,
      orElse: () => MediaUploadStatus.local,
    );
    final rawSortOrder = json['sortOrder'];
    final parsedSortOrder = rawSortOrder is num
        ? rawSortOrder.toInt()
        : int.tryParse(rawSortOrder?.toString() ?? '');

    return UploadedImageModel(
      id: (json['id'] ?? '').toString(),
      url: (json['url'] ?? '').toString(),
      localPath: json['localPath']?.toString(),
      fileName: json['fileName']?.toString(),
      remoteId: json['remoteId']?.toString(),
      remoteUrl: json['remoteUrl']?.toString(),
      sortOrder: parsedSortOrder,
      isPrimary: (json['isPrimary'] as bool?) ?? false,
      uploadStatus: parsedStatus,
      errorMessage: json['errorMessage']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'url': url,
    if (localPath != null) 'localPath': localPath,
    if (fileName != null) 'fileName': fileName,
    if (remoteId != null) 'remoteId': remoteId,
    if (remoteUrl != null) 'remoteUrl': remoteUrl,
    if (sortOrder != null) 'sortOrder': sortOrder,
    'isPrimary': isPrimary,
    'uploadStatus': uploadStatus.name,
    if (errorMessage != null) 'errorMessage': errorMessage,
  };

  UploadedImageModel copyWith({
    String? id,
    String? url,
    String? localPath,
    String? fileName,
    String? remoteId,
    String? remoteUrl,
    int? sortOrder,
    bool? isPrimary,
    MediaUploadStatus? uploadStatus,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return UploadedImageModel(
      id: id ?? this.id,
      url: url ?? this.url,
      localPath: localPath ?? this.localPath,
      fileName: fileName ?? this.fileName,
      remoteId: remoteId ?? this.remoteId,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      sortOrder: sortOrder ?? this.sortOrder,
      isPrimary: isPrimary ?? this.isPrimary,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }
}
