pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "SleepyDYYT"
includeBuild("Glasmio-main/Glasmio-main")
include(":runtime", ":sample", ":render-probe", ":douyin-module")
