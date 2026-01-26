# 1. 베이스 이미지 (톰캣 9 + 자바 11)
FROM tomcat:9.0-jdk11-openjdk-slim

# 2. 기존 톰캣 루트 경로 삭제
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# ▼ [추가] 지갑 폴더를 서버 안으로 복사하는 명령어
RUN mkdir -p /usr/local/tomcat/wallet
COPY wallet /usr/local/tomcat/wallet

# 3. WAR 파일 복사 (Maven으로 빌드된 파일 이름이 뭐든 간에 복사함)
COPY target/*.war /usr/local/tomcat/webapps/ROOT.war

# 4. 8080 포트 열기
EXPOSE 8080

# 5. 실행 명령어
CMD ["catalina.sh", "run"]