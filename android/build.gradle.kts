import org.gradle.api.tasks.Delete

// Minimal root Gradle file for Flutter Android (Kotlin DSL)
// Repositories are defined in settings.gradle.kts via dependencyResolutionManagement.
// DO NOT add repositories here or Gradle will complain.

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
