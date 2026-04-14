import 'package:equatable/equatable.dart';

abstract class BouquetBuilderState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BouquetBuilderInitial extends BouquetBuilderState {}

class BouquetBuilderLoading extends BouquetBuilderState {}

class BouquetBuilderLoaded extends BouquetBuilderState {
  final String bouquetId;
  final List<dynamic> flowers;
  final String wrappingStyle;
  final String ribbonType;
  final String theme;
  final List<String> stickers;
  final String animationType;
  final String? musicFile;

  BouquetBuilderLoaded({
    required this.bouquetId,
    this.flowers = const [],
    this.wrappingStyle = 'Classic Paper',
    this.ribbonType = 'Satin Bow',
    this.theme = 'Romantic',
    this.stickers = const [],
    this.animationType = 'Falling Petals',
    this.musicFile,
  });

  BouquetBuilderLoaded copyWith({
    String? bouquetId,
    List<dynamic>? flowers,
    String? wrappingStyle,
    String? ribbonType,
    String? theme,
    List<String>? stickers,
    String? animationType,
    String? musicFile,
  }) {
    return BouquetBuilderLoaded(
      bouquetId: bouquetId ?? this.bouquetId,
      flowers: flowers ?? this.flowers,
      wrappingStyle: wrappingStyle ?? this.wrappingStyle,
      ribbonType: ribbonType ?? this.ribbonType,
      theme: theme ?? this.theme,
      stickers: stickers ?? this.stickers,
      animationType: animationType ?? this.animationType,
      musicFile: musicFile ?? this.musicFile,
    );
  }

  @override
  List<Object?> get props => [
    bouquetId,
    flowers,
    wrappingStyle,
    ribbonType,
    theme,
    stickers,
    animationType,
    musicFile,
  ];
}

class BouquetBuilderError extends BouquetBuilderState {
  final String message;

  BouquetBuilderError(this.message);

  @override
  List<Object?> get props => [message];
}
