# Java Class-File API Hello World Translator

[JEP 484 Class-File API](https://openjdk.org/jeps/484) (previously [JEP 457](https://openjdk.org/jeps/457) and [JEP 466](https://openjdk.org/jeps/466)) is an API introduced in Java 24 to provide a standard API for parsing, generating, and transforming Java class files.

The example here shows how easy it is to use to read and modify an existing class file. 
The example modifies a single `ldc` instruction to change the constant printed from "Hello World" to
another string provided as an argument.

For examples of generating a class from scratch see [Java Class-File API Hello World](https://github.com/mrjameshamilton/java-class-file-api-hello-world)
and [Java Class-File API Brainf*ck Compiler](https://github.com/mrjameshamilton/bf-jep457).

# Building

You'll need at least JDK 24. The easiest way to install the latest Java on Linux or macOS is with [SDKMAN!](https://sdkman.io/)
(on Windows, [SDKMAN! runs under WSL](https://sdkman.io/install/), or you can download a build from [jdk.java.net](https://jdk.java.net/27/)):

```shell
sdk install java 27.0.1.1-open
```

You can then execute the `run.sh` script which will
compile and execute `HelloWorld.java` and `HelloWorldTranslator.java`.
`HelloWorldTranslator` will transform `HelloWorld.class`, changing
the constant "Hello World" into the script argument,
and then executing it.

```shell
$ ./run.sh "Hallo Wereld"
```

# Similar projects

There are many similar projects for parsing,
generating, and transforming Java class files, including:

* [ASM](https://asm.ow2.io/)
* [ProGuardCORE](https://github.com/Guardsquare/proguard-core)
* [ByteBuddy](https://bytebuddy.net/#/)
