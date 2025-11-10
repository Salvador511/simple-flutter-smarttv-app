import com.android.build.gradle.LibraryExtension
import com.android.build.gradle.LibraryPlugin

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

subprojects {
    plugins.withType(LibraryPlugin::class.java) {
        if (name == "flutter_inappwebview") {
            extensions.findByType(LibraryExtension::class.java)?.let { libraryExt ->
                if (libraryExt.namespace.isNullOrBlank()) {
                    libraryExt.namespace = "com.pichillilorenzo.flutter_inappwebview"
                }
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
