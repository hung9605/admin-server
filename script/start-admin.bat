cd "project\admin-server
call mvn clean install
start "AdminServer" java -jar "target/admin-server-0.0.1-SNAPSHOT.jar"
echo "start successfully"