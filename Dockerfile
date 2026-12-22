FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca

WORKDIR /srv
COPY build/libs/github-slack-bridge-all.jar app.jar

EXPOSE 8080
# Distroless has no shell, so exec form only. The JVM flags come from an argument file: jvm.args in
# helm/github-slack-bridge/values.yaml in github-slack-bridge-deployment-config, mounted from a ConfigMap.
ENTRYPOINT ["java", "@/etc/application-config/jvm.args", "-jar", "app.jar"]
