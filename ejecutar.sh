#!/bin/bash
set -e
cd "$(dirname "$0")"
export JAVA_HOME="$(/usr/libexec/java_home -v 17)"
export PATH="$JAVA_HOME/bin:$PATH"
mvn clean package
BASE="$(brew --prefix)/var/lib/tomcat@10"
if [ ! -d "$BASE/webapps" ]; then BASE="$(brew --prefix tomcat@10)/libexec"; fi
if [ ! -d "$BASE/webapps" ]; then echo 'No se encontró webapps de Tomcat 10'; exit 1; fi
cp target/GlowCurl.war "$BASE/webapps/GlowCurl.war"
brew services restart tomcat@10
for i in {1..45}; do
 if curl -fsSL http://localhost:8080/GlowCurl/clientes >/dev/null 2>&1; then open http://localhost:8080/GlowCurl/clientes; exit 0; fi
 sleep 1
done
echo 'La aplicación no respondió. Revisa los logs de Tomcat.'; exit 1
