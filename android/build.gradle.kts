buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.android.tools.build:gradle:8.12.0")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val rootBuildDir = File(rootProject.projectDir, "../../build").canonicalFile
rootProject.buildDir = rootBuildDir

subprojects {
    project.buildDir = File(rootBuildDir, project.name)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
