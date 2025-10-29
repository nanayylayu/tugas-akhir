// Root-level Gradle file (Kotlin DSL)

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Atur lokasi build output agar sesuai dengan struktur Flutter
val newBuildDir: Directory = rootProject.layout.buildDirectory
    .dir("../../build")
    .get()
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)
}

// Pastikan encoding UTF-8 (mencegah error di Windows)
gradle.projectsEvaluated {
    tasks.withType<JavaCompile> {
        options.encoding = "UTF-8"
    }
}

// Task bersih (clean project)
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
