📱 Mobile Screen Tester

A simple and interactive Flutter app to test mobile screen responsiveness, touch input accuracy, and grid precision — ideal for diagnosing screen hardware issues or evaluating multi-touch performance.

<!-- Optional: Add a screenshot -->

🔧 Features

🔲 Responsive grid layout – 10x18 grid for precise touch interaction.

🎨 Color cycling – Cells automatically change color if untouched.

👆 Touch tracking – Visually highlights touched cells and counts total touches.

🔊 Audible feedback – Beep sound on each tap (from bundled asset).

🌗 Immersive full-screen mode – Hides system UI for distraction-free testing.

🔄 Reset functionality – Quickly reset the grid with one tap.

🚀 Getting Started
Prerequisites

Flutter SDK (3.10+ recommended)

Dart

A real Android/iOS device or emulator

Installation

Clone the repository:

git clone https://github.com/yourusername/screen-tester.git
cd screen-tester


Install dependencies:

flutter pub get


Run the app:

flutter run

📁 Assets

The app uses a sound file located at:

assets/beep.mp3


Make sure your pubspec.yaml includes:

flutter:
  assets:
    - assets/beep.mp3

📸 Screenshots
<!-- Add if available -->
Tap Test	Grid View	Color Cycle

	
	
✅ Use Cases

🔧 Screen calibration checks

🧪 Multi-touch testing

👨‍🔬 QA for app/device testing

🧒 Child touch interaction experiments

📦 Dependencies

audioplayers

Flutter SDK

📜 License

MIT License.
Feel free to modify and use it for testing, debugging, or education.

💡 Future Enhancements

Save touch logs

Sound toggle or custom sound picker

Adjustable grid size

Multi-touch gesture tracking
