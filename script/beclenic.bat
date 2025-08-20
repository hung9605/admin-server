cd "project\beclinic
call mvn clean install
start "BeClenic" java -jar "target/beclinic-0.0.1.jar"
echo "start successfully"