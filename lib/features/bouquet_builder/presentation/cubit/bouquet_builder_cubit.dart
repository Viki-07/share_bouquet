import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:sharebouquet/data/models/flower_model.dart';
import 'package:sharebouquet/features/bouquet_builder/presentation/cubit/bouquet_builder_state.dart';

class BouquetBuilderCubit extends Cubit<BouquetBuilderState> {
  BouquetBuilderCubit() : super(BouquetBuilderInitial());

  void initializeBouquet() {
    final bouquetId = const Uuid().v4();
    emit(BouquetBuilderLoaded(bouquetId: bouquetId));
  }

  void addFlower(String type, String color, double x, double y) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final flower = FlowerModel(
        id: const Uuid().v4(),
        type: type,
        color: color,
        x: x,
        y: y,
      );

      final updatedFlowers = [...currentState.flowers, flower];
      emit(currentState.copyWith(flowers: updatedFlowers));
    }
  }

  void updateFlowerPosition(String flowerId, double x, double y) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedFlowers = currentState.flowers.map((flower) {
        if (flower is FlowerModel && flower.id == flowerId) {
          return flower.copyWith(x: x, y: y);
        }
        return flower;
      }).toList();

      emit(currentState.copyWith(flowers: updatedFlowers));
    }
  }

  void updateFlowerRotation(String flowerId, double rotation) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedFlowers = currentState.flowers.map((flower) {
        if (flower is FlowerModel && flower.id == flowerId) {
          return flower.copyWith(rotation: rotation);
        }
        return flower;
      }).toList();

      emit(currentState.copyWith(flowers: updatedFlowers));
    }
  }

  void updateFlowerScale(String flowerId, double scale) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedFlowers = currentState.flowers.map((flower) {
        if (flower is FlowerModel && flower.id == flowerId) {
          return flower.copyWith(scale: scale);
        }
        return flower;
      }).toList();

      emit(currentState.copyWith(flowers: updatedFlowers));
    }
  }

  void removeFlower(String flowerId) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedFlowers = currentState.flowers
          .where((flower) => flower is FlowerModel && flower.id != flowerId)
          .toList();

      emit(currentState.copyWith(flowers: updatedFlowers));
    }
  }

  void updateWrappingStyle(String style) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(wrappingStyle: style));
    }
  }

  void updateRibbonType(String ribbon) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(ribbonType: ribbon));
    }
  }

  void updateTheme(String theme) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(theme: theme));
    }
  }

  void addSticker(String sticker) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedStickers = [...currentState.stickers, sticker];
      emit(currentState.copyWith(stickers: updatedStickers));
    }
  }

  void removeSticker(String sticker) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      final updatedStickers = currentState.stickers
          .where((s) => s != sticker)
          .toList();
      emit(currentState.copyWith(stickers: updatedStickers));
    }
  }

  void updateAnimationType(String animation) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(animationType: animation));
    }
  }

  void updateMusicFile(String? musicFile) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(musicFile: musicFile));
    }
  }

  void applySmartSuggestion(String suggestionType) {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;

      // AI-based smart suggestions
      switch (suggestionType.toLowerCase()) {
        case 'romantic':
          emit(
            currentState.copyWith(
              theme: 'Romantic',
              wrappingStyle: 'Premium Silk',
              ribbonType: 'Satin Bow',
              animationType: 'Heart Float',
              musicFile: 'romantic_piano.mp3',
            ),
          );
          // Auto-add some romantic flowers
          _addSuggestedFlowers(
            ['Rose', 'Rose', 'Rose'],
            ['Red', 'Pink', 'Red'],
          );
          break;

        case 'sorry':
          emit(
            currentState.copyWith(
              theme: 'Sorry',
              wrappingStyle: 'Classic Paper',
              ribbonType: 'Silk Ribbon',
              animationType: 'Falling Petals',
              musicFile: 'peaceful.mp3',
            ),
          );
          _addSuggestedFlowers(
            ['Lily', 'Rose', 'Carnation'],
            ['White', 'Pink', 'White'],
          );
          break;

        case 'best friend vibes':
          emit(
            currentState.copyWith(
              theme: 'Best Friend Vibes',
              wrappingStyle: 'Modern Minimalist',
              ribbonType: 'Glitter Sparkle',
              animationType: 'Confetti Burst',
              musicFile: 'celebration.mp3',
            ),
          );
          _addSuggestedFlowers(
            ['Sunflower', 'Daisy', 'Tulip'],
            ['Yellow', 'White', 'Mixed'],
          );
          break;

        default:
          break;
      }
    }
  }

  void _addSuggestedFlowers(List<String> types, List<String> colors) {
    // Add flowers at random positions
    for (int i = 0; i < types.length; i++) {
      addFlower(types[i], colors[i], 100.0 + (i * 50.0), 150.0 + (i * 40.0));
    }
  }

  void clearBouquet() {
    if (state is BouquetBuilderLoaded) {
      final currentState = state as BouquetBuilderLoaded;
      emit(currentState.copyWith(flowers: [], stickers: []));
    }
  }
}
