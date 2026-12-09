import java.io.FileInputStream
import java.util.Properties
import org.gradle.api.GradleException

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

val configuredStoreFile = keystoreProperties.getProperty("storeFile")
    ?.takeIf { it.isNotBlank() }
    ?.let { path ->
        val direct = file(path)
        if (direct.isAbsolute || direct.exists()) direct else rootProject.file(path)
    }

val hasReleaseKeystore = if (keystorePropertiesFile.exists()) {
    val missingFields = buildList {
        if (keystoreProperties.getProperty("storeFile").isNullOrBlank()) add("storeFile")
        if (keystoreProperties.getProperty("storePassword").isNullOrBlank()) add("storePassword")
        if (keystoreProperties.getProperty("keyAlias").isNullOrBlank()) add("keyAlias")
        if (keystoreProperties.getProperty("keyPassword").isNullOrBlank()) add("keyPassword")
    }
    if (missingFields.isNotEmpty()) {
        throw GradleException(
            "android/key.properties belum lengkap, field kosong: ${missingFields.joinToString(", ")}"
        )
    }
    if (configuredStoreFile == null || !configuredStoreFile.exists()) {
        throw GradleException(
            "File keystore tidak ditemukan di: ${configuredStoreFile?.absolutePath ?: keystoreProperties.getProperty("storeFile")}"
        )
    }
    true
} else {
    false
}

if (System.getenv("REQUIRE_RELEASE_SIGNING") == "true" && !hasReleaseKeystore) {
    throw GradleException(
        "Release signing wajib dikonfigurasi melalui android/key.properties saat REQUIRE_RELEASE_SIGNING=true."
    )
}

android {
    namespace = "com.example.sawitku"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.sawitku"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = configuredStoreFile
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                // Fallback ke debug key hanya untuk build lokal saat android/key.properties belum disiapkan.
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
