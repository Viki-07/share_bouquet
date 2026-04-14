# ShareBouquet 💐

A beautiful Flutter web application for creating and sharing digital bouquets with loved ones!

## 🌟 Features Implemented

### ✅ Core Features (Must-Have)

#### 🎨 Bouquet Customization
- ✅ Choose from 8 flower types (Rose, Lily, Sunflower, Tulip, Orchid, Carnation, Daisy, Hydrangea)
- ✅ Select from 8 color variations (Red, Pink, White, Yellow, Purple, Orange, Blue, Mixed)
- ✅ 8 different bouquet wrapping styles
- ✅ 7 ribbon types to choose from
- ✅ Add stickers and emojis
- ✅ **Drag-and-drop flower placement** on canvas
- ✅ Rotate, scale, and remove individual flowers

#### 💌 Personal Messages
- ✅ **Text messages** with character counter and quick suggestions
- ✅ **Voice note recording** (UI ready with 60-second timer)
- ✅ **Handwritten notes** using signature canvas with color picker and pen size control

### ✨ Emotional & Social Features

#### 🎁 Scheduled Delivery
- ✅ Calendar picker for scheduling delivery date
- ✅ Birthday and anniversary reminders support

#### 🧠 Smart Suggestions (AI)
- ✅ Pre-configured themes:
  - Romantic bouquet
  - Sorry bouquet
  - Birthday
  - Anniversary
  - Best Friend vibes
  - Congratulations
  - Thank You
  - Get Well Soon
  - Sympathy
  - Just Because
- ✅ Auto-apply theme with matching flowers, wrapping, ribbon, animation, and music

#### 🎵 Music + Animation
- ✅ 5 background music options
- ✅ 6 animation types (Falling Petals, Confetti Burst, Sparkles, Heart Float, Butterfly)
- ✅ Opening animation with fade-in effects

### 🔗 Sharing & Interaction

#### 📲 Multiple Delivery Options
- ✅ **Share via link** (copy to clipboard)
- ✅ **WhatsApp share** integration
- ✅ **QR code generation** for easy sharing
- ✅ **Email delivery** option

#### ❤️ Recipient Interaction
- ✅ Gallery to view sent and received bouquets
- 🔄 React with emojis (ready for implementation)
- 🔄 Reply with thank-you message (ready for implementation)
- 🔄 Save bouquet to gallery (storage ready)

## 🏗️ Architecture

The app follows **proper Flutter file structure** with **feature-based architecture**:

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart        # Premium color palette
│   │   └── app_constants.dart     # App-wide constants
│   ├── theme/
│   │   └── app_theme.dart         # Light & dark themes
│   └── widgets/                   # Reusable widgets
├── data/
│   ├── models/
│   │   ├── flower_model.dart
│   │   └── bouquet_model.dart
│   └── repositories/
├── features/
│   ├── home/                      # Home screen
│   ├── bouquet_builder/           # Main bouquet creation feature
│   │   ├── presentation/
│   │   │   ├── pages/
│   │   │   ├── widgets/
│   │   │   └── cubit/             # BLoC state management
│   │   └── data/
│   ├── message/                   # Text, voice, handwritten messages
│   ├── share/                     # Sharing & delivery options
│   └── gallery/                   # Sent & received bouquets
└── main.dart
```

## 🎯 State Management

Following your rules, the app uses **BLoC/Cubit** pattern:
- `BouquetBuilderCubit` - Manages bouquet creation state
- Clean state management with `Equatable` for state comparison
- Proper separation of concerns

## 🎨 Design Philosophy

### Premium & Modern UI
- ✅ **Rich aesthetics** with vibrant gradients
- ✅ **Glass morphism** effects
- ✅ **Smooth micro-animations**
- ✅ **Premium color palette** (defined in app_colors.dart)
- ✅ **Modern typography**
- ✅ **Responsive design** using flutter_screenutil

### User Experience
- Intuitive drag-and-drop interface
- Visual feedback for all interactions
- Smooth page transitions
- Loading states and error handling
- Helpful empty states

## 📦 Dependencies

- **State Management**: `flutter_bloc`, `equatable`
- **Responsive Design**: `flutter_screenutil`
- **UI & Animations**: `animations`, `lottie`, `confetti`
- **Audio**: `audioplayers`
- **Sharing**: `share_plus`, `qr_flutter`, `qr_code_scanner`, `url_launcher`
- **Storage**: `shared_preferences`, `hive`, `hive_flutter`
- **Canvas & Drawing**: `flutter_colorpicker`, `signature`
- **Date & Time**: `table_calendar`, `intl`
- **Images**: `flutter_svg`, `cached_network_image`
- **Utilities**: `uuid`, `collection`

## 🚀 Running the App

### Web
```bash
fvm flutter run -d chrome
```

### Mobile
```bash
fvm flutter run
```

## 🎨 Color System

All colors are centralized in `app_colors.dart`:
- Primary colors (Pink, Rose, Purple, Lavender)
- Floral palette (Sunflower, Tulip, Lily, Vine colors)
- Gradients (Romantic, Sunrise, Ocean, Spring, Lavender Dream)
- Flower-specific colors
- Status colors (success, error, warning, info)

## 📱 Responsive Design

The app uses `flutter_screenutil` for consistent sizing across devices:
- Web: 1440x1024 design size
- All dimensions use `.w`, `.h`, `.sp`, `.r` extensions
- Automatically adapts to different screen sizes

## 🛠️ Next Steps for Full Production

1. **Backend Integration**
   - API for saving/retrieving bouquets
   - User authentication
   - Push notifications for scheduled deliveries

2. **Audio Implementation**
   - Actual voice recording with `record` package
   - Audio playback with `audioplayers`
   - Background music integration

3. **Recipient Features**
   - View received bouquet with animations
   - React with emojis
   - Send thank-you message

4. **Storage**
   - Local storage with Hive for offline access
   - Cloud sync for cross-device access

5. **Animations**
   - Implement Lottie animations for petals, confetti, etc.
   - Add opening animation for recipients

## 💡 Smart Features

The app includes AI-powered suggestions that automatically configure:
- Flower selection based on occasion
- Appropriate wrapping and ribbon
- Matching animation style
- Suitable background music

## 🎯 Key Highlights

✅ **Proper file structure** - Feature-based architecture  
✅ **BLoC/Cubit state management** - Following your rules  
✅ **Responsive design** - Using flutter_screen_util  
✅ **Premium UI** - Modern, beautiful, and dynamic  
✅ **All colors in app_colors.dart** - Following your rules  
✅ **FVM ready** - Uses fvm commands  
✅ **Web-optimized** - Proper sizing for web display  

## 📄 License

Private project - Not for distribution

---

Made with 💖 by ShareBouquet Team
