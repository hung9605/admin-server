cd "project\OAuthServer"
call mvn clean install
start "OAuthServer" java -jar "target/OAuthServer-1.0-SNAPSHOT.jar"
echo "start successfully"
echo Waiting 20 seconds for OAuthServer to start...
timeout /t 20 /nobreak
echo start CustomerManagement
cd "../"
cd "customermanagement"
call mvn clean install
start "Customer Server" java -jar "target/customermanagement-0.0.2.jar"
echo "start successfully"
