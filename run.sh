#!/bin/bash

JAVA_MAJOR_VERSION=$(java -version 2>&1 | sed -E -n 's/.* version "([^.-]*).*"/\1/p' | cut -d' ' -f1)

if [[ "$JAVA_MAJOR_VERSION" -lt 24 ]]; then
  echo "Java version 24 required"
  exit 1
fi

rm -f HelloWorld.class HelloWorldTranslator.class
javac HelloWorld.java 2>/dev/null
javac HelloWorldTranslator.java 2>/dev/null
java -cp . HelloWorldTranslator HelloWorld.class "${1:-Hello Wereld}"
java HelloWorld
