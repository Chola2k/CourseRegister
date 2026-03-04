# Use Tomcat base image
FROM tomcat:11.0-jdk21-temurin

# Set working directory to Tomcat webapps
WORKDIR /usr/local/tomcat/webapps/

# Clean out any old deployment of DWP
RUN rm -rf /usr/local/tomcat/webapps/CourseRegister /usr/local/tomcat/webapps/CourseRegister.war

# Copy the new WAR directly
COPY CourseRegister.war ./CourseRegister.war

# Render provides dynamic port
ENV PORT=$PORT
EXPOSE $PORT
# Start Tomcat
CMD ["catalina.sh", "run"]