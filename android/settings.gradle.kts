pluginManagement {
    // Change this path ONLY if your Flutter SDK is not in C:\flutter
    includeBuild("C:/flutter/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    // Loader plugin that exposes dev.flutter.flutter-gradle-plugin
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"

    // Android + Kotlin plugin versions
    id("com.android.application") version "8.7.0" apply false
    id("org.jetbrains.kotlin.android") version "2.1.0" apply false
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.PREFER_SETTINGS)
    repositories {
        google()
        mavenCentral()
        maven {
            url = uri("https://storage.googleapis.com/download.flutter.io")
        }
    }
}

rootProject.name = "android"
include(":app")
