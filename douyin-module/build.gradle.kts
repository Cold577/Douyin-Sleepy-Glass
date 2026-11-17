plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.plugin.compose")
}

android {
    namespace = "io.github.cold577.sleepydouyin"
    compileSdk = 37
    defaultConfig {
        applicationId = "io.github.cold577.sleepyliquid"
        minSdk = 33
        targetSdk = 35
        versionCode = 79
        versionName = "0.3.66-adapter"
    }
    buildFeatures { compose = true; buildConfig = true }
    buildTypes {
        getByName("release") {
            // Same local certificate permits an in-place update. Disable app
            // debugging overhead without renaming Xposed/reflection entry points.
            signingConfig = signingConfigs.getByName("debug")
            isDebuggable = false
            isMinifyEnabled = false
        }
    }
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
