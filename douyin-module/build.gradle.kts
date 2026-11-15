plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.plugin.compose")
}

android {
    namespace = "io.github.cold577.sleepydouyin"
    compileSdk = 37
    defaultConfig {
        applicationId = "io.github.cold577.sleepydouyin"
        minSdk = 33
        targetSdk = 35
        versionCode = 37
        versionName = "0.3.24-adapter"
    }
    buildFeatures { compose = true; buildConfig = true }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

dependencies {
    implementation(project(":runtime"))
    implementation("androidx.activity:activity-compose:1.13.0")
    implementation("androidx.compose.foundation:foundation:1.12.1")
    compileOnly("io.github.libxposed:api:102.0.0")
}
