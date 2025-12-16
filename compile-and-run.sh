#!/bin/bash

# Script pour compiler et démarrer le projet avec Java 21

echo "======================================"
echo "Compilation et démarrage du projet"
echo "======================================"
echo ""

# Configurer Java 21
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

# Vérifier Java
echo "1. Vérification de Java..."
if [ -d "$JAVA_HOME" ]; then
    echo "✅ Java 21 configuré: $JAVA_HOME"
    $JAVA_HOME/bin/java -version 2>&1 | head -1
    echo ""
else
    echo "❌ Java 21 n'est pas installé dans $JAVA_HOME"
    echo ""
    echo "Pour installer Java 21:"
    echo "  sudo apt-get update"
    echo "  sudo apt-get install -y openjdk-21-jdk"
    echo ""
    exit 1
fi

# Nettoyer et compiler
echo "2. Nettoyage et compilation..."
./mvnw clean package -DskipTests

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Compilation réussie!"
    echo ""
    echo "3. Démarrage de l'application..."
    echo "   L'application sera accessible sur http://localhost:8080"
    echo "   Swagger UI: http://localhost:8080/swagger-ui/index.html"
    echo "   H2 Console: http://localhost:8080/h2-console"
    echo ""
    ./mvnw spring-boot:run
else
    echo ""
    echo "❌ Erreur de compilation"
    echo ""
    echo "Consultez les erreurs ci-dessus pour plus de détails."
    exit 1
fi

