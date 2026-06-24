# PHONE CAPACITY (Demo Application)

This is the example application showing how to implement and use the `flutter_device_info_plus` plugin to build a beautiful, professional, and interactive hardware diagnostics dashboard.

---

## 📱 Features

The **PHONE CAPACITY** application provides a premium dark-themed dashboard divided into three main tabs:

### 1. 📱 Général (General Info)
* **Hero Device Card**: A high-impact gradient card displaying the device name, model, manufacturer, and Android release version.
* **Identity details**: Explores manufacturer, model, brand, Android build ID, Linux kernel version, and unique secure Android ID.
* **Display details**: Shows screen resolution, diagonal size in inches, refresh rate (Hz), pixel density (Dpi), active orientation, and HDR support capability.
* **Security & Encryption**: Visual check of lock screen status, fingerprint reader availability, face unlock capability, and storage encryption status (e.g., File-Based Encryption).

### 2. ⚙️ Matériel (Hardware & Memory)
* **Real-time Memory (RAM) Gauge**: A sleek progress bar displaying memory usage percentage, total commercial memory, and free system-addressable memory.
* **Commercial RAM Explanation**: An interactive info dialog explaining the difference between marketing RAM (rounded, e.g. 8.0 GB, using `advertisedMem` on Android 14+) and actual system-addressable physical RAM.
* **Internal Storage Gauge**: Progress bar showing used vs free space in Gigabytes.
* **Processor (CPU) specifications**: Shows CPU model name, instruction set architecture (e.g. arm64-v8a), logical core count, maximum hardware frequency, and lists supported CPU features (NEON, AES, VFP, etc.) in modern tags.

### 3. 🔋 Statut (Live Systems)
* **Battery Diagnostics**: Gauge showing live level, charging state (charging, discharging, full), hardware battery capacity in mAh, temperature, voltage, and health status (good, cold, dead, failure, etc.).
* **Live Network Status**: Connection type (Wi-Fi, cellular, ethernet), link speed estimation, internet validation status, local IP, and hardware MAC address.
* **Active Sensors Check**: Interactive grid list checking system accessibility for Accelerometer, Gyroscope, Magnetometer, Proximity, Light, Barometer, Temperature, Humidity, Step Counter, and Heart Rate.

---

## 🔍 Special Features

* **Real-time Search Filter**: A global search bar in the app bar allows users to filter all parameters from all categories dynamically.
* **Copy to Clipboard**: Clicking on any parameter row automatically copies its value to the system clipboard and displays a stylish SnackBar.
* **JSON Raw Export**: An action button in the AppBar extracts all retrieved device information, structures it into a pretty-printed JSON, and copies it to the clipboard.

---

## 🚀 How to Run

1. Make sure you have the [Flutter SDK](https://flutter.dev/docs/get-started/install) installed.
2. Connect an Android device or start an emulator (API level 24 or higher).
3. Navigate to the `example` folder and run:
   ```bash
   flutter pub get
   flutter run
   ```
