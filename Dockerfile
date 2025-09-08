# Sử dụng Tomcat 9 chính thức (JDK 11)
FROM tomcat:9.0-jdk11

# Xóa webapps mặc định (ROOT, docs, examples…)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR của bạn vào Tomcat
# Render sẽ build Ant trước khi tạo image, nên WAR phải có sẵn trong dist/
COPY dist/ch06_ex2_survey.war /usr/local/tomcat/webapps/ROOT.war

# Mở cổng 8080
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
