FROM ubuntu
WORKDIR /app
RUN apt update
RUN apt install openjdk-17-jdk -y
ADD apache-tomcat-9.0.118.tar.gz /opt/
COPY target/java-web-app.war /opt/apache-tomcat-9.0.118/webapps/
EXPOSE 8080
CMD ["/opt/apache-tomcat-9.0.118/bin/catalina.sh","run"]
