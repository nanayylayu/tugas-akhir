// File: android/settings.gradle.kts
// Ini adalah konfigurasi Gradle Kotlin DSL untuk Flutter project

pluginManagement {
    repositories {
        // Repositori utama tempat plugin dan dependency diambil
        google()
        mavenCentral()
        gradlePluginPortal()
    }

    // Konfigurasi plugin Flutter Gradle
    plugins {
        id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

// Wajib untuk proyek Flutter agar plugin Flutter dikenali
include(":app")
