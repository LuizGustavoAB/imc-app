APP_NAME="imc-app"
PORT=8080
IMAGE_NAME="imc-app"

echo "Iniciando o deploy"
echo "Buildando a iamgem docker"
docker build -t $IMAGE_NAME .

echo "Verificando e removendo caso haja container antigo"
docker rm -f $APP_NAME > /dev/null 2>&1 || true

echo "Subindo um novo container em segundo plano (-d)"
docker run -d -p $PORT:$PORT --name $APP_NAME $IMAGE_NAME

echo "Adicionado um sleep para garantir que o script vai aguardar o upload da aplicação"
sleep 5

echo "Realizando teste de acesso a aplicação"
HTTP_STATUS=$(curl -o /dev/null -s -w "%{http_code}" http://localhost:$PORT/imc.html)
if [ "$HTTP_STATUS" -ne 200 ]; then
    echo "Não foi possível conectar com a aplicação - retornou HTTP $HTTP_STATUS"
    echo "Removendo o container"
    docker rm -f $APP_NAME
    exit 1
fi
echo "Sucesso ao tentar se conectar. Aplicação está no ar!"

echo "Testando o endpoint POST /imc"
RESPONSE=$(curl -s -X POST http://localhost:$PORT/imc -H "Content-Type: application/json" -d '{"peso":70,"altura":1.75,"sexo":"M"}')
echo "Resposta do POST: $RESPONSE"
echo "$RESPONSE" | grep -q '"imc":"22.86"' || (echo "Falha ao realziar cálculo do IMC por api"; docker rm -f $APP_NAME; exit 1)
echo "Sucesso ao calcular o IMC por api"

echo "Deploy local foi finalizado! Acessar: http://localhost:$PORT/imc.html"