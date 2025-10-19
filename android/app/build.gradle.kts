plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
    id("org.jetbrains.kotlin.android")
    id("com.google.gms.google-services") // ✅ Firebase plugin
}

android {
    namespace = "com.example.walker_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

        lintOptions {
            isCheckReleaseBuilds = false
        }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
        freeCompilerArgs = listOf("-Xjvm-default=all")
    }

    sourceSets {
        getByName("main").java.srcDirs("src/main/kotlin")
    }

    defaultConfig {
        applicationId = "com.example.walker_app" // ✅ Must match Firebase registration
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // Signing with the debug key for now (ok for development)
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // ✅ Firebase BoM ensures compatible versions
    implementation(platform("com.google.firebase:firebase-bom:34.4.0"))

    // ✅ Firebase products you want to use
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-firestore")
    // You can add more here as needed (e.g., storage, functions, etc.)

        // Note: Flutter plugins are added automatically by the Flutter tooling.

    // Explicit Flutter embedding for Kotlin compilation (debug)
    implementation("io.flutter:flutter_embedding_debug:1.0.0-d2913632a4578ee4d0b8b1c4a69888c8a0672c4b")

}
