📖 Sobre o Projeto

Este projeto consiste em um website completo para uma academia fictícia ("Accessibility Fitness"), desenvolvido com foco primário em acessibilidade web e conteúdo dinâmico. O sistema permite que usuários naveguem por treinos, suplementos e informações de saúde utilizando ferramentas de inclusão integradas.

Diferente de sites comuns, este projeto implementa um backend em PHP conectado a um banco de dados MySQL robusto (V10), permitindo que textos, vídeos, treinos e informações de login sejam gerenciados dinamicamente, mantendo a compatibilidade com leitores de tela e navegação por teclado.

🚀 Funcionalidades Principais

♿ Acessibilidade (A11y)

Barra de Controle: Ferramentas globais para aumentar/diminuir fonte e resetar padrões.

Alto Contraste: Modo noturno/alto contraste com cores otimizadas (Amarelo/Preto) para baixa visão.

Text-to-Speech (TTS): Leitura de voz nativa via JavaScript (SpeechSynthesisUtterance) para descrever o conteúdo da página e vídeos.

Navegação Semântica: HTML estruturado para leitores de tela.

💻 Sistema & Conteúdo

Autenticação: Login, Cadastro de Usuários e Recuperação de Senha.

Gestão de Treinos: Catálogo de exercícios (Musculação, HIIT, Yoga) carregados via banco de dados.

Lutas e Modalidades: Páginas detalhadas sobre Boxe, Jiu-Jitsu e Muay Thai.

Informações de Saúde: Alertas sobre anabolizantes e guia de suplementos.

Multimídia: Integração de vídeos com descrições textuais acessíveis.

🛠️ Tecnologias Utilizadas

O projeto foi construído utilizando uma stack clássica e robusta:

Frontend:

HTML5 Semântico

Tailwind CSS (via CDN) para estilização responsiva.

JavaScript (Vanilla) para manipulação de DOM e API de Voz.

Backend:

PHP 8.x (Renderização dinâmica e lógica de servidor).

Banco de Dados:

MySQL (Engine InnoDB) com relacionamentos e chaves estrangeiras.

🗄️ Estrutura do Banco de Dados

O projeto utiliza um script SQL complexo (banco_academia_completo.sql) que gerencia:

usuarios: Gestão de acesso e níveis (admin/user).

modalidades & treinos: Armazena exercícios, horários e instrutores.

conteudos_paginas: Permite editar textos da Home e Login sem mexer no código.

videos_acessibilidade: Mapeia vídeos e suas descrições para cegos.

suplementos & saude: Catálogo de produtos e informações médicas.

📸 Screenshots

(Você pode adicionar as imagens do seu projeto aqui)

Página Inicial

Modo Alto Contraste

Login







⚙️ Como Executar

Pré-requisitos

Um servidor local (XAMPP, WAMP, Laragon) ou Docker.

PHP 7.4 ou superior.

MySQL.

Passo a Passo

Clone o repositório:

git clone [https://github.com/seu-usuario/site-academia.git](https://github.com/seu-usuario/site-academia.git)


Mova os arquivos:
Coloque a pasta do projeto dentro do diretório do seu servidor (ex: htdocs no XAMPP).

Configure o Banco de Dados:

Acesse o PHPMyAdmin ou seu gerenciador SQL.

Crie um banco chamado academia.

Importe o arquivo banco_academia_completo.sql fornecido na raiz do projeto.

Configure a Conexão:
Verifique se o arquivo conexao.php está com as credenciais corretas:

$servidor = "localhost";
$usuario = "root";
$senha = ""; // Sua senha do MySQL
$banco = "academia";
# -Accessibility-Fitness-Web-Project
Uma plataforma web de academia focada em inclusão, com ferramentas nativas de acessibilidade, gestão dinâmica de conteúdo e sistema completo de usuários.
