const express = require('express');
const app = express();

app.use(express.json());
app.use(express.static('public'));

const PORT = process.env.PORT || 8080;

app.post('/imc', (req, res) => {
  let { peso, altura} = req.body;

  const pesoNum   = Number(peso);
  const alturaNum = Number(altura);

  if (!pesoNum || !alturaNum || alturaNum <= 0 || pesoNum <= 0) {
    return res.status(400).json({
      erro: 'Peso e altura precisam ser números válidos'
    });
  }

  const imc      = (pesoNum / (alturaNum * alturaNum));
  const imcFinal = imc.toFixed(2);

  // Classificação mais detalhada do IMC
  let classificacao = '';

  if (imc < 18.5) classificacao    = 'Abaixo do peso';
  else if (imc < 25) classificacao = 'Peso ideal';
  else if (imc < 30) classificacao = 'Sobrepeso';
  else if (imc < 35) classificacao = 'Obesidade Grau I';
  else if (imc < 40) classificacao = 'Obesidade Grau II';
  else classificacao               = 'Obesidade Grau III';

  res.json({
    imc: imcFinal,
    classificacao,
  });
});

app.listen(PORT, () => {
  console.log(`Aplicação rodando na porta: ${PORT}`);
});