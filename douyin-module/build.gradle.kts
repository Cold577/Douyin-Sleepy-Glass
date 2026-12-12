plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.plugin.compose")
}

// HostAppleDock shares the navigation driver with the pinned Glasmio composite build.
val glasmioUiBuild = file("../Glasmio-main/Glasmio-main/glasmio-ui/build").toPath().normalize()
tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>().configureEach {
    if (name == "compileDebugKotlin" || name == "compileReleaseKotlin") {
        friendPaths.from(libraries.filter { it.toPath().normalize().startsWith(glasmioUiBuild) })
    }
}

android {
    namespace = "io.github.cold577.sleepydouyin"
    compileSdk = 37
    compileSdkMinor = 1
    packaging {
        resources {
            excludes += "/DebugProbesKt.bin"
        }
    }
    defaultConfig {
        applicationId = "io.github.cold577.sleepyliquid"
        minSdk = 33
        targetSdk = 35
        versionCode = 195
        versionName = "0.5.0.34"
        ndk {
            abiFilters += "arm64-v8a"
        }
    }
    buildFeatures { compose = true; buildConfig = true }
    val releaseStorePath = System.getenv("SLEEPYLIQUID_SIGNING_STORE")
    val releaseStorePassword = System.getenv("SLEEPYLIQUID_SIGNING_PASSWORD")
    val releaseKeyPassword = System.getenv("SLEEPYLIQUID_SIGNING_KEY_PASSWORD")
    signingConfigs {
        create("publication") {
            if (!releaseStorePath.isNullOrBlank()) {
                storeFile = file(releaseStorePath)
            }
            storePassword = releaseStorePassword
            keyAlias = "sleepyliquid"
            keyPassword = releaseKeyPassword
        }
    }
    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("publication")
            isDebuggable = false
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    testOptions.unitTests.all {
        it.javaLauncher.set(javaToolchains.launcherFor { languageVersion.set(JavaLanguageVersion.of(21)) })
    }
}

dependencies {
    implementation(project(":runtime"))
    implementation("io.github.neoruaa.glasmio:glasmio-glass:0.1.4")
    implementation("io.github.neoruaa.glasmio:glasmio-ui:0.1.4")
    implementation("io.github.neoruaa.glasmio:glasmio-scaffold:0.1.4")
    implementation("io.github.neoruaa.glasmio:glasmio-preference:0.1.4")
    implementation("androidx.activity:activity-compose:1.13.0")
    implementation("androidx.compose.foundation:foundation:1.12.1")
    compileOnly("io.github.libxposed:api:102.0.0")
    implementation("io.github.libxposed:service:102.0.0")
    testImplementation("junit:junit:4.13.2")
}

