plugins {
    id("com.android.application")
    id("kotlin-android")
    // Flutter plugin harus setelah Android & Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.sensey_coffee"

    // Biarkan compile/target dari flutter.* (aman)
    compileSdk = flutter.compileSdkVersion

    // *** Penting: Paksa NDK yg diminta webview_flutter_android
    ndkVersion = "27.0.12077973"

    compileOptions {
        // *** Disarankan: gunakan Java 17
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        // *** Sesuaikan ke 17 juga
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.sensey_coffee"

        // Pastikan minSdk >= 21
        minSdk = maxOf(21, flutter.minSdkVersion)
        targetSdk = flutter.targetSdkVersion

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // pakai debug keystore sementara agar `flutter run --release` jalan
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
