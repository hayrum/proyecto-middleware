# Stage 1: Build
FROM maven:3.9-eclipse-temurin-17-alpine AS builder

WORKDIR /build

# Copiar solo pom.xml para cachear dependencias
COPY pom.xml .

# Descargar dependencias
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY src ./src

# Compilar y empaquetar
RUN mvn clean package -DskipTests -q

# Stage 2: Runtime - Imagen base más ligera
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Crear usuario no-root
RUN addgroup -g 1000 spring && \
    adduser -D -u 1000 -G spring spring

# Copiar el JAR generado
COPY --from=builder --chown=spring:spring /build/target/inventory-service-1.0.0.jar /app/app.jar

# Usuario no-root
USER spring

# Configurar variables de entorno
ENV JAVA_OPTS="-XX:+UseG1GC -XX:MaxRAMPercentage=75.0 -XX:+UseStringDeduplication"

# Puerto
EXPOSE 8080

# Health check mejorado
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8080/actuator/health || exit 1

# Comando de inicio - ejecutar JAR directamente
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar"]
