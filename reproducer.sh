#!/bin/bash
F=src/main/java/org/acme/GreetingResource.java
for i in 1 2 3 4 5; do
  curl localhost:8080/hello
  sed -i "s/return \".*\"/return \"Round $i\"/" $F
  sleep 2.1
done
curl localhost:8080/hello
sed -i 's/return ".*"/return "Hello from Quarkus REST"/' $F
