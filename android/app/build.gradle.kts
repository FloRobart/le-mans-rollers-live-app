import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

/*=================*/
/* RELEASE SIGNING */
/*=================*/
// Release signing key, described by android/key.properties: never committed (see android/.gitignore
// and android/key.properties.example). On the developer machine, it points to the keystore kept
// outside of the repository. The CI writes this file from the secrets of the repository, just
// before the build.
//
// Without it, a release build is signed with the debug key, so that `flutter build apk --release`
// works on any machine. A debug-signed APK installs on a phone, but no store accepts it, and it
// cannot be updated by an APK signed with the release key.
val releaseKeystorePropertiesFile = rootProject.file("key.properties")
val releaseKeystoreProperties = Properties()

if (releaseKeystorePropertiesFile.exists()) {
    releaseKeystorePropertiesFile.inputStream().use { releaseKeystoreProperties.load(it) }
}

/** A value of key.properties, with a clear error when it is missing. */
fun releaseKeystoreProperty(name: String): String {
    return releaseKeystoreProperties.getProperty(name)?.takeIf { it.isNotBlank() }
        ?: throw GradleException(
            "android/key.properties must define '$name', see android/key.properties.example"
        )
}

if (!releaseKeystorePropertiesFile.exists()) {
    // Printed once, only when a release task is about to run
    gradle.taskGraph.whenReady {
        if (allTasks.any { task -> task.name.endsWith("Release") }) {
            logger.warn(
                "WARNING: android/key.properties not found, the release build is signed with " +
                    "the DEBUG key. To sign with the release key, see android/key.properties.example."
            )
        }
    }
}

android {
    namespace = "fr.florobart.le_mans_rollers_live.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Android forbids "-" in an application ID, so "fr.florobart.le-mans-rollers-live.app" uses "_" here.
        applicationId = "fr.florobart.le_mans_rollers_live.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // The Android Gradle plugin adds to the APK the list of its dependencies, encrypted for
    // Google only: F-Droid refuses this unreadable block. The App Bundle keeps it.
    dependenciesInfo {
        includeInApk = false
    }

    signingConfigs {
        if (releaseKeystorePropertiesFile.exists()) {
            create("release") {
                // A relative path is resolved from the android/app/ folder; an absolute one works too
                storeFile = file(releaseKeystoreProperty("storeFile"))
                storePassword = releaseKeystoreProperty("storePassword")
                keyAlias = releaseKeystoreProperty("keyAlias")
                keyPassword = releaseKeystoreProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // The release key when android/key.properties exists, the debug key otherwise
            signingConfig = signingConfigs.findByName("release") ?: signingConfigs.getByName("debug")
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
