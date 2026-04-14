import 'package:equatable/equatable.dart';
import 'package:sharebouquet/data/models/flower_model.dart';

class BouquetModel extends Equatable {
  final String id;
  final List<FlowerModel> flowers;
  final String wrappingStyle;
  final String ribbonType;
  final String theme;
  final List<String> stickers;
  final DateTime createdAt;
  final String? senderName;
  final String? recipientName;

  // Message
  final String? textMessage;
  final String? voiceNotePath;
  final String? handwrittenNotePath;

  // Delivery
  final DateTime? scheduledDelivery;

  // Animation & Music
  final String animationType;
  final String? musicFile;

  // Sharing
  final String? shareLink;
  final String? qrCode;

  // Status
  final bool isSent;
  final bool isReceived;
  final DateTime? receivedAt;

  const BouquetModel({
    required this.id,
    required this.flowers,
    required this.wrappingStyle,
    required this.ribbonType,
    required this.theme,
    this.stickers = const [],
    required this.createdAt,
    this.senderName,
    this.recipientName,
    this.textMessage,
    this.voiceNotePath,
    this.handwrittenNotePath,
    this.scheduledDelivery,
    this.animationType = 'Falling Petals',
    this.musicFile,
    this.shareLink,
    this.qrCode,
    this.isSent = false,
    this.isReceived = false,
    this.receivedAt,
  });

  BouquetModel copyWith({
    String? id,
    List<FlowerModel>? flowers,
    String? wrappingStyle,
    String? ribbonType,
    String? theme,
    List<String>? stickers,
    DateTime? createdAt,
    String? senderName,
    String? recipientName,
    String? textMessage,
    String? voiceNotePath,
    String? handwrittenNotePath,
    DateTime? scheduledDelivery,
    String? animationType,
    String? musicFile,
    String? shareLink,
    String? qrCode,
    bool? isSent,
    bool? isReceived,
    DateTime? receivedAt,
  }) {
    return BouquetModel(
      id: id ?? this.id,
      flowers: flowers ?? this.flowers,
      wrappingStyle: wrappingStyle ?? this.wrappingStyle,
      ribbonType: ribbonType ?? this.ribbonType,
      theme: theme ?? this.theme,
      stickers: stickers ?? this.stickers,
      createdAt: createdAt ?? this.createdAt,
      senderName: senderName ?? this.senderName,
      recipientName: recipientName ?? this.recipientName,
      textMessage: textMessage ?? this.textMessage,
      voiceNotePath: voiceNotePath ?? this.voiceNotePath,
      handwrittenNotePath: handwrittenNotePath ?? this.handwrittenNotePath,
      scheduledDelivery: scheduledDelivery ?? this.scheduledDelivery,
      animationType: animationType ?? this.animationType,
      musicFile: musicFile ?? this.musicFile,
      shareLink: shareLink ?? this.shareLink,
      qrCode: qrCode ?? this.qrCode,
      isSent: isSent ?? this.isSent,
      isReceived: isReceived ?? this.isReceived,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'flowers': flowers.map((f) => f.toJson()).toList(),
      'wrappingStyle': wrappingStyle,
      'ribbonType': ribbonType,
      'theme': theme,
      'stickers': stickers,
      'createdAt': createdAt.toIso8601String(),
      'senderName': senderName,
      'recipientName': recipientName,
      'textMessage': textMessage,
      'voiceNotePath': voiceNotePath,
      'handwrittenNotePath': handwrittenNotePath,
      'scheduledDelivery': scheduledDelivery?.toIso8601String(),
      'animationType': animationType,
      'musicFile': musicFile,
      'shareLink': shareLink,
      'qrCode': qrCode,
      'isSent': isSent,
      'isReceived': isReceived,
      'receivedAt': receivedAt?.toIso8601String(),
    };
  }

  factory BouquetModel.fromJson(Map<String, dynamic> json) {
    return BouquetModel(
      id: json['id'] as String,
      flowers: (json['flowers'] as List)
          .map((f) => FlowerModel.fromJson(f as Map<String, dynamic>))
          .toList(),
      wrappingStyle: json['wrappingStyle'] as String,
      ribbonType: json['ribbonType'] as String,
      theme: json['theme'] as String,
      stickers: (json['stickers'] as List?)?.cast<String>() ?? [],
      createdAt: DateTime.parse(json['createdAt'] as String),
      senderName: json['senderName'] as String?,
      recipientName: json['recipientName'] as String?,
      textMessage: json['textMessage'] as String?,
      voiceNotePath: json['voiceNotePath'] as String?,
      handwrittenNotePath: json['handwrittenNotePath'] as String?,
      scheduledDelivery: json['scheduledDelivery'] != null
          ? DateTime.parse(json['scheduledDelivery'] as String)
          : null,
      animationType: json['animationType'] as String? ?? 'Falling Petals',
      musicFile: json['musicFile'] as String?,
      shareLink: json['shareLink'] as String?,
      qrCode: json['qrCode'] as String?,
      isSent: json['isSent'] as bool? ?? false,
      isReceived: json['isReceived'] as bool? ?? false,
      receivedAt: json['receivedAt'] != null
          ? DateTime.parse(json['receivedAt'] as String)
          : null,
    );
  }

  @override
  List<Object?> get props => [
    id,
    flowers,
    wrappingStyle,
    ribbonType,
    theme,
    stickers,
    createdAt,
    senderName,
    recipientName,
    textMessage,
    voiceNotePath,
    handwrittenNotePath,
    scheduledDelivery,
    animationType,
    musicFile,
    shareLink,
    qrCode,
    isSent,
    isReceived,
    receivedAt,
  ];
}
