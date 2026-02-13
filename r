<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz CONAMA 357/2005</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .quiz-container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            max-width: 600px;
            width: 100%;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .status-bar {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            color: #7f8c8d;
            font-size: 0.9em;
        }

        .question {
            font-size: 1.2em;
            margin-bottom: 20px;
            color: #34495e;
            font-weight: 600;
        }

        .options {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .option-btn {
            padding: 12px;
            border: 2px solid #bdc3c7;
            border-radius: 5px;
            background: none;
            cursor: pointer;
            text-align: left;
            transition: all 0.3s;
            font-size: 1em;
        }

        .option-btn:hover:not([disabled]) {
            background-color: #ecf0f1;
            border-color: #3498db;
        }

        .option-btn.correct {
            background-color: #d4edda;
            border-color: #28a745;
            color: #155724;
        }

        .option-btn.wrong {
            background-color: #f8d7da;
            border-color: #dc3545;
            color: #721c24;
        }

        #next-btn {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            font-size: 1.1em;
            display: none;
        }

        #next-btn:hover {
            background-color: #2980b9;
        }

        .result-screen {
            text-align: center;
            display: none;
        }

        .score {
            font-size: 2em;
            font-weight: bold;
            color: #2c3e50;
            margin: 20px 0;
        }
    </style>
</head>
<body>

<div class="quiz-container">
    <div id="quiz-screen">
        <h1>Simulado CONAMA 357</h1>
        <div class="status-bar">
            <span id="question-count">Questão 1 de X</span>
            <span id="score-count">Pontos: 0</span>
        </div>
        <div class="question" id="question-text">
            Carregando questão...
        </div>
        <div class="options" id="options-container"></div>
        <button id="next-btn" onclick="nextQuestion()">Próxima Questão</button>
    </div>

    <div id="result-screen" class="result-screen">
        <h1>Resultado Final</h1>
        <p>Você completou o simulado sobre a Resolução 357/2005.</p>
        <div class="score" id="final-score">0/0</div>
        <button style="margin-top:20px; padding:10px 20px; background-color:#3498db; color:white; border:none; border-radius:5px; cursor:pointer;" onclick="location.reload()">Reiniciar Quiz</button>
    </div>
</div>

<script>
    const questions = [
        {
            question: "Qual é o principal objetivo da Resolução CONAMA nº 357/2005?",
            options: ["Critérios para licenciamento de postos.", "Classificação dos corpos de água e diretrizes ambientais.", "Regras para desmatamento em APP.", "Emissão de gases por veículos."],
            correct: 1
        },
        {
            question: "Segundo a Resolução 357, as águas doces são classificadas em:",
            options: ["Classes A, B, C e D.", "Classes 1, 2, 3, 4 e 5.", "Classe Especial e Classes 1, 2, 3 e 4.", "Potáveis e Não Potáveis."],
            correct: 2
        },
        {
            question: "As águas de Classe Especial são destinadas a:",
            options: ["Navegação apenas.", "Abastecimento humano com desinfecção simplificada e preservação em UCs.", "Dessedentação de animais.", "Recreação secundária."],
            correct: 1
        },
        {
            question: "O que define o termo 'zona de mistura' nesta resolução?",
            options: ["Região onde ocorre a diluição inicial do efluente.", "Encontro de águas doces e salgadas.", "Tratamento de esgoto industrial.", "Zona de proibição de lançamentos."],
            correct: 0
        },
        {
            question: "Para águas doces de Classe 1, qual é o padrão de OD exigido?",
            options: ["Não inferior a 2 mg/L.", "Não inferior a 6 mg/L.", "Superior a 10 mg/L.", "Não há exigência."],
            correct: 1
        },
        {
            question: "Para o lançamento de efluentes, qual é o limite máximo de Temperatura estabelecido?",
            options: ["30°C", "35°C", "40°C", "45°C"],
            correct: 2
        },
        {
            question: "O pH dos efluentes deve ser mantido entre quais valores para lançamento direto?",
            options: ["5,0 a 9,0", "6,0 a 9,0", "6,5 a 8,5", "4,0 a 10,0"],
            correct: 0
        },
        {
            question: "Águas com salinidade igual ou superior a 30% são classificadas como:",
            options: ["Doces", "Salobras", "Salinas", "Minerais"],
            correct: 2
        },
        {
            question: "As águas salobras apresentam salinidade entre quais valores?",
            options: ["0,05% e 0,5%", "Maior que 0,5% e menor que 30%", "Superior a 30%", "Exatamente 15%"],
            correct: 1
        },
        {
            question: "Qual o limite de óleos minerais para o lançamento de efluentes?",
            options: ["Até 10 mg/L", "Até 20 mg/L", "Até 50 mg/L", "Ausência total"],
            correct: 1
        },
        {
            question: "A Resolução 357 define 'Carga Poluente' como:",
            options: ["A cor da água.", "A quantidade de poluente transportado na unidade de tempo.", "Volume total de esgoto.", "Pressão hidrostática."],
            correct: 1
        },
        {
            question: "As águas de Classe 4 (Doces) são destinadas prioritariamente a:",
            options: ["Abastecimento humano", "Irrigação de hortaliças", "Navegação e harmonia paisagística", "Aquicultura"],
            correct: 2
        },
        {
            question: "O regime de vazão de referência para corpos d'água lóticos é a:",
            options: ["Média anual", "Q7,10", "Máxima histórica", "Vazão de cheia"],
            correct: 1
        },
        {
            question: "Em águas doces de Classe 2, o limite de DBO 5 dias a 20°C é de até:",
            options: ["2 mg/L O2", "5 mg/L O2", "10 mg/L O2", "15 mg/L O2"],
            correct: 1
        },
        {
            question: "Qual o valor máximo permitido de Materiais Sedimentáveis no lançamento (1h cone Imhoff)?",
            options: ["Até 1 mL/L", "Até 5 mL/L", "Até 10 mL/L", "Até 20 mL/L"],
            correct: 0
        },
        {
            question: "Nas águas de Classe Especial, é permitido o lançamento de efluentes domésticos?",
            options: ["Sim, se tratados.", "Somente com zona de mistura.", "Não, é vedado qualquer lançamento.", "Apenas em dias de chuva."],
            correct: 2
        },
        {
            question: "Limite de coliformes termotolerantes para Classe 1 (Abastecimento Humano):",
            options: ["Não exceder 200/100ml.", "Não exceder 1.000/100ml.", "Não exceder 2.500/100ml.", "Ausente."],
            correct: 0
        },
        {
            question: "A cor verdadeira em águas de Classe 2 deve ser de até:",
            options: ["50 mg Pt/L", "75 mg Pt/L", "100 mg Pt/L", "250 mg Pt/L"],
            correct: 1
        },
        {
            question: "O que significa a sigla DBO?",
            options: ["Demanda Biológica de Ozônio", "Demanda Bioquímica de Oxigênio", "Densidade Biológica Orgânica", "Depósito de Bactérias"],
            correct: 1
        },
        {
            question: "As águas Salinas de Classe 3 destinam-se a:",
            options: ["Contato primário", "Recifes de coral", "Navegação e harmonia paisagística", "Aquicultura"],
            correct: 2
        },
        {
            question: "Eficiência mínima de remoção de DBO para esgotos sanitários:",
            options: ["50%", "60%", "80%", "95%"],
            correct: 1
        },
        {
            question: "Qual parâmetro mede a transparência da água?",
            options: ["pH", "Condutividade", "Turbidez", "Salinidade"],
            correct: 2
        },
        {
            question: "O que são 'Condições de Lançamento'?",
            options: ["Clima no dia.", "Diretrizes e limites de carga/concentração.", "Profundidade do rio.", "Distância da foz."],
            correct: 1
        },
        {
            question: "Qual classe permite irrigação de hortaliças consumidas cruas?",
            options: ["Classe Especial", "Classes Especial e 1", "Classes Especial, 1 e 2", "Todas."],
            correct: 2
        },
        {
            question: "A variação de temperatura no corpo receptor não pode exceder:",
            options: ["1°C", "3°C", "5°C", "10°C"],
            correct: 1
        }
    ];

    let currentIndex = 0;
    let score = 0;

    const qText = document.getElementById('question-text');
    const optCont = document.getElementById('options-container');
    const qCount = document.getElementById('question-count');
    const sCount = document.getElementById('score-count');
    const nBtn = document.getElementById('next-btn');

    function loadQuestion() {
        const data = questions[currentIndex];
        qText.innerText = data.question;
        qCount.innerText = `Questão ${currentIndex + 1} de ${questions.length}`;
        optCont.innerHTML = '';
        nBtn.style.display = 'none';

        data.options.forEach((opt, i) => {
            const btn = document.createElement('button');
            btn.innerText = opt;
            btn.classList.add('option-btn');
            btn.onclick = () => check(i, btn);
            optCont.appendChild(btn);
        });
    }

    function check(idx, btn) {
        const correct = questions[currentIndex].correct;
        const all = optCont.children;
        for (let b of all) b.disabled = true;

        if (idx === correct) {
            btn.classList.add('correct');
            score++;
            sCount.innerText = `Pontos: ${score}`;
        } else {
            btn.classList.add('wrong');
            all[correct].classList.add('correct');
        }
        nBtn.style.display = 'block';
    }

    function nextQuestion() {
        currentIndex++;
        if (currentIndex < questions.length) loadQuestion();
        else {
            document.getElementById('quiz-screen').style.display = 'none';
            document.getElementById('result-screen').style.display = 'block';
            document.getElementById('final-score').innerText = `${score} / ${questions.length}`;
        }
    }

    loadQuestion();
</script>
</body>
</html>
