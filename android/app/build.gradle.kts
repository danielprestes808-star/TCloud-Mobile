import java.io.FileInputStream
import java.util.Properties
plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile =
    rootProject.file("key.properties")

if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use {
        keystoreProperties.load(it)
    }
}
val releaseSigningProperties = listOf(
    "keyAlias",
    "keyPassword",
    "storeFile",
    "storePassword",
)

// `key.properties` guarda o caminho absoluto do keystore, que costuma apontar
// para outra unidade em checkouts diferentes (D:\TCloud, E:\TCloud, ...).
// Se o caminho configurado não existir, usamos a cópia versionada em
// `signing/` do próprio repositório.
fun resolveStoreFile(raw: String?): File? {
    val value = raw?.trim().orEmpty()
    if (value.isEmpty()) return null

    val direct = file(value)
    if (direct.exists()) return direct

    val name = direct.name
    return listOf(
            // Keystore versionado no topo do monorepo (TCloud/signing).
            rootProject.file("../../signing/$name"),
            rootProject.file("../signing/$name"),
            rootProject.file("signing/$name"),
            file(name),
        )
        .firstOrNull { it.exists() } ?: direct
}

val releaseStoreFile = resolveStoreFile(
    keystoreProperties.getProperty("storeFile"),
)
val hasReleaseSigningConfig = releaseSigningProperties.all {
    !keystoreProperties.getProperty(it).isNullOrBlank()
}

android {
    namespace = "com.tcloud.mobile"
    // permission_handler_android 14 exige compileSdk 37; o SDK 37 está
    // instalado localmente e o targetSdk continua o padrão do Flutter.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.tcloud.mobile"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // x86_64 só é usado por emulador e responde por ~95 MB do APK. As
        // bibliotecas nativas dos plugins vêm em todas as ABIs; filtrar aqui
        // remove a variante de emulador do pacote de publicação.
        ndk {
            abiFilters.clear()
            abiFilters.addAll(listOf("arm64-v8a", "armeabi-v7a"))
        }
    }

    if (hasReleaseSigningConfig) {
        signingConfigs {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = releaseStoreFile
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }
    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName(
                if (hasReleaseSigningConfig) "release" else "debug",
            )
            // x86_64 só é usado por emulador. O Flutter decide as ABIs pelo
            // `--target-platform`; o build de publicação usa
            // `android-arm,android-arm64` (ver README > Desempenho).
            // Estabilidade RC: evita crash de WorkManager/Room sob R8.
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    implementation("androidx.work:work-runtime-ktx:2.10.3")
    implementation("androidx.core:core:1.13.1")
    implementation("androidx.appcompat:appcompat:1.7.1")
}

flutter {
    source = "../.."
}
