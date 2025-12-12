CREATE DATABASE academia;
USE academia;

DROP TABLE IF EXISTS usuarios;
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_usuario VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    nivel_acesso ENUM('admin', 'usuario') DEFAULT 'usuario'
);

INSERT INTO usuarios (nome_usuario, email, senha, nivel_acesso) VALUES
('admin', 'admin@academia.com', 'admin123', 'admin'),
('joao_silva', 'joao@email.com', 'senha123', 'usuario'),
('maria_fit', 'maria@email.com', 'fitness2024', 'usuario');

-- Recuperação de Senha
DROP TABLE IF EXISTS recuperacao_senha;
CREATE TABLE recuperacao_senha (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) NOT NULL,
    token VARCHAR(255) NOT NULL,
    data_expiracao DATETIME NOT NULL,
    usado BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (email) REFERENCES usuarios(email) ON DELETE CASCADE
);

-- Categorias
DROP TABLE IF EXISTS categorias_conteudo;
CREATE TABLE categorias_conteudo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(200)
);

INSERT INTO categorias_conteudo (nome, descricao) VALUES 
('Treinos', 'Vídeos e guias de musculação e exercícios'),
('Dança', 'Aulas de dança e expressão corporal inclusiva'),
('Artes Marciais', 'Defesa pessoal e lutas adaptadas'),
('Saúde', 'Informações sobre anabolizantes e bem-estar'),
('Suplementos', 'Produtos e suplementação alimentar'),
('Fitness', 'Aulas de condicionamento e bem-estar geral');

-- Vídeos
DROP TABLE IF EXISTS videos_acessibilidade;
CREATE TABLE videos_acessibilidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slug VARCHAR(50) UNIQUE, 
    titulo VARCHAR(150) NOT NULL,
    descricao_curta TEXT,
    descricao_acessivel TEXT,
    caminho_video VARCHAR(255),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias_conteudo(id)
);

INSERT INTO videos_acessibilidade (slug, titulo, descricao_curta, descricao_acessivel, caminho_video, categoria_id) VALUES 
('video1', 'Treino Adaptado de Musculação', 'Adaptações para exercícios de força.', 'Instrutor demonstra supino e rosca com elásticos.', 'videos/video1.mp4', 1),
('video2', 'Aula de Dança Inclusiva', 'Movimentos adaptados e ritmo.', 'Grupo misto dançando em círculo.', 'videos/video2.mp4', 2),
('video3', 'Artes Marciais Adaptadas', 'Defesa pessoal técnica.', 'Técnicas de alavanca e torção.', 'videos/video3.mp4', 3),
('video12', 'Show Especial de Dança', 'Apresentação em palco.', 'Palco com luz azul, dançarino em cadeira de rodas.', 'videos/video12.mp4', 2),
('home_hero', 'Vídeo Institucional Home', 'Pessoas treinando na academia.', 'Vídeo mostra diversas pessoas realizando exercícios em ambiente moderno e iluminado.', './videos/treino1.mp4', 6);

-- Anabolizantes/Saúde
DROP TABLE IF EXISTS informacoes_saude;
CREATE TABLE informacoes_saude (
    id INT AUTO_INCREMENT PRIMARY KEY,
    chave_busca VARCHAR(50) UNIQUE, 
    nome_comercial VARCHAR(100),
    riscos TEXT, 
    efeitos_colaterais TEXT, 
    categoria_id INT DEFAULT 4, 
    FOREIGN KEY (categoria_id) REFERENCES categorias_conteudo(id)
);

INSERT INTO informacoes_saude (chave_busca, nome_comercial, riscos, efeitos_colaterais) VALUES 
('deca', 'Deca-Durabolin', 'Alta retenção líquida, acne severa e risco cardíaco.', 'Aumento da pressão arterial, sobrecarga renal e hepática.', 4),
('dura', 'Durateston', 'Alterações hormonais agressivas, calvície e agressividade.', 'Ginecomastia, atrofia testicular e insônia severa.', 4);

-- Suplementos
DROP TABLE IF EXISTS suplementos;
CREATE TABLE suplementos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao_curta VARCHAR(255),
    descricao_detalhada TEXT,
    imagem_url VARCHAR(255),
    preco DECIMAL(10, 2),
    estoque INT DEFAULT 0,
    categoria_id INT DEFAULT 5, 
    FOREIGN KEY (categoria_id) REFERENCES categorias_conteudo(id)
);

INSERT INTO suplementos (nome, descricao_curta, descricao_detalhada, imagem_url, preco, estoque, categoria_id) VALUES
('Whey Protein Isolado', 'Proteína de rápida absorção.', 'Whey 100% isolado, zero lactose.', 'img/whey.jpg', 129.90, 50, 5),
('Creatina Monohidratada', 'Aumento de força.', 'Creatina pura micronizada.', 'img/creatina.jpg', 69.90, 100, 5),
('BCAA 2:1:1', 'Aminoácidos essenciais.', 'Leucina, Isoleucina e Valina.', 'img/bcaa.jpg', 49.90, 30, 5);

-- ==========================================================
-- 3. AULAS E MODALIDADES
-- ==========================================================

DROP TABLE IF EXISTS modalidades;
CREATE TABLE modalidades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    beneficios TEXT, 
    imagem_card_url VARCHAR(500), 
    nome_instrutor VARCHAR(100),
    especialidade_instrutor VARCHAR(100),
    foto_instrutor_url VARCHAR(500),
    horarios TEXT, 
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias_conteudo(id)
);

INSERT INTO modalidades (nome, descricao, beneficios, imagem_card_url, nome_instrutor, especialidade_instrutor, foto_instrutor_url, horarios, categoria_id) VALUES
-- Lutas
(
    'Boxe', 
    'O boxe é uma arte marcial e esporte de combate que utiliza apenas os punhos.',
    'Aumento da resistência;Melhora da coordenação;Alívio do estresse',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuA54tWc7js3bfhskSsmTLEGvt5uEq9lkAxrg2yQPJAUUQFa0RN5a115WXv_yBeF7nBzVi7eI6PKMERm8KN3qPdtWrPFrfa5cgMouS3m-dNUMM2Y35U0s7jKm3Lxy_hQoYcJ1U-tF2LiW6xak2HhTcrkUxJkrTWBRDJf7-VSQjcrYo9v7zQXpsiBnb_afYENa80rI8xmkhyT4tLMhA2pQJmU0lL9XdPcr_s8BIZKzmHxZbYt0xKYlkDmcxf-64fTjxNJEHU-L9akArA',
    'Carlos "Punho de Aço" Silva', 'Especialista em Boxe Olímpico', 
    'https://lh3.googleusercontent.com/aida-public/AB6AXuByxHXfd6TRGk8X4IjED0B2ef8hv1-8oX__yz-cLr38BD8QOVCsYKSxRE25_n69CIBrascGZK-jGxrG5b-fd1ItpRvVjJ00NCtk8nop3evhg4JxiH4J8Hp_adz024J6RhVA0_6NI_86K78La7NSkK3cNRKuslKkyHRv-csQh9LSI3pezXXlAUCorPb-d9-fs16JmpMrufKc-7C-B4AZsK6J4v89QwRAuB-QjrDBCWFz-8Xjn9-E9jtz7NI8bc83GK1eVxZwmzkKTqs',
    'Segunda & Quarta: 19:00', 3
),
(
    'Jiu-Jitsu', 'Arte suave focada em luta de solo e alavancas.', NULL,
    'https://lh3.googleusercontent.com/aida-public/AB6AXuAB6EFipUXohmJLWAynnOIUYxzSh_a_1ezIL9tGdZIp0WzVys5eTe92of72BNyI8dMRNTyhrab-fGdU0uSxpFM5qYjakXGXeIGaby1bctR-nypRl47a3BRF1JY0K0wiYiJbPe481G1HsRQEhXjQ4JCrNPYfx641s_jD0WOyPwS4ZPjUnZKICZJ9e9O9D0ivPm-7O229dq-aNtA3fujm0wJOnm-kmuf3ApYmdnPcUtCZCZXEtfpNnp3sQGdZs1jpM_rWue2Y0cdbHLM',
    NULL, NULL, NULL, NULL, 3
),
(
    'Muay Thai', 'A arte das oito armas.', NULL,
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDnU0BVeRI7gigIjxAFTRch9l7aOPmXmRZoyNg6p_tFEJ0mZOFs6Ij86pitdAKvL300potPX4SQn1ZuldXSCJxoyaRy2xtl1NGAqQI5zhAnvaPA6s4AiVauRkGl0eolgR37GYxhANs-DdIjbs_ya3uooEXsGtwi6qla9NcKFGvdv6rNkxoUXg-_a8n22EC8LJ3_i26wDKfLKaCXuGmF594or4cEoNFCjtxJiAyrDIHZBXkP4Boc2ODUgiSwO8lxK-MOX-GCBOuAUOc',
    NULL, NULL, NULL, NULL, 3
),
-- Fitness
(
    'Musculação', 'Fortaleça seus músculos.', NULL, 
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCy5xVhVDWUvalWFeD98tJGYJFdzdH-bBLUO61omVbHY1ZMuxONj55MIPIA2Qisyv0p1gVKVrO9AkatudTdLTmgDa855A_wZcZiiAat1r6mq5rkVXwvaTqKPAzu9dVqX6764ZfiyfsI9QAWDqt5acwP_0ZV7A802e_2JGDqpFWPK32ZgU7K7HREv28sNUw34FFl7SiMZp6qp2BC0SjdJNPMb7pkv-yV3LwMefpWrvuloROQrfF6ctrBi1PEWvTme5IvS_7X6f4BuDY', 
    NULL, NULL, NULL, NULL, 6
),
(
    'HIIT', 'Queime calorias em tempo recorde.', NULL, 
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDf3zQEtn3fb41oe_fTqBoLVHJxko-Uwvz4iegy9V3dFR2sd1HK2YfTjM0uCd7gM1qqoJ0UXYGMRNikn4ZpUAoAREVQqehRB7CXDwtpv8UtrHLlE4RuIoJrBRRIeF8mmSo-477I77yiohqu1kUIzWpljiiId9q36PrtbJP8v_LwB2NL4lmJ8YzAvZjeG-5GUaKmKRiuZNKp-pZA380lfghqmF7-Kb1eBm2tSFIK86MQktZz1Ko8_HO2Ro7QJ4btKoouRNEPs27RHJA', 
    NULL, NULL, NULL, NULL, 6
),
(
    'Yoga', 'Flexibilidade e equilíbrio.', NULL, 
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBLA5LLnqfXQFV3UkL5aqiIksArVBGkGnBPClyP1kdcIedZzELiImcZ_XOSIYoAlcWjByLrZLhgn5KulyPQ2b1VuRCHsKAzDaiZmVmt9c8TGq307pT-tigDJMcn0v2lZoqystBurDE81PW8rkPJNQUl23ZIwcCe56BoiAJLcUcPDUocdPzkErxmwxoCZXA4QDRmiCEkxR6T8syDaM9vK9kyOxpJ45T4o1pyEj-tkNw0iUyql8MJb4mVsuGHbXpbd0_zA4aubb06GTw', 
    NULL, NULL, NULL, NULL, 6
);

DROP TABLE IF EXISTS diferenciais;
CREATE TABLE diferenciais (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    icone_material VARCHAR(50), 
    ordem INT DEFAULT 0
);

INSERT INTO diferenciais (titulo, descricao, icone_material, ordem) VALUES
('Equipamentos Modernos', 'Aparelhos de última geração.', 'fitness_center', 1),
('Aulas em Grupo', 'Aulas de HIIT, Yoga, Spinning.', 'groups', 2),
('Acompanhamento Profissional', 'Instrutores prontos para criar seu plano.', 'clinical_notes', 3);

-- ==========================================================
-- 5. CONTEÚDOS INSTITUCIONAIS
-- ==========================================================

-- Mensagens de Contato
DROP TABLE IF EXISTS mensagens_contato;
CREATE TABLE mensagens_contato (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NULL, 
    email_remetente VARCHAR(150) NOT NULL,
    mensagem TEXT NOT NULL,
    data_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('nova', 'lida', 'respondida') DEFAULT 'nova',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

-- Depoimentos
DROP TABLE IF EXISTS depoimentos;
CREATE TABLE depoimentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NULL,
    nome_pessoa VARCHAR(100),
    foto_url VARCHAR(255),
    texto_depoimento TEXT,
    video_url VARCHAR(255),
    descricao_visual_video TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

INSERT INTO depoimentos (nome_pessoa, foto_url, texto_depoimento, video_url, descricao_visual_video, usuario_id) VALUES 
('Fabiano', 'img/fabiano_perfil.jpg', 'A academia mudou minha vida.', 'videos/fabiano_treino.mp4', 'Fabiano veste uma regata.', 2),
('Ana Costa', 'https://lh3.googleusercontent.com/...', 'Encontrei aqui o suporte que precisava.', NULL, 'Foto de Ana sorrindo.', 3);

-- Conteúdos das Páginas (Atualizado com Login)
DROP TABLE IF EXISTS conteudos_paginas;
CREATE TABLE conteudos_paginas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pagina VARCHAR(50) NOT NULL, 
    secao VARCHAR(50), 
    titulo VARCHAR(150),
    conteudo_texto TEXT,
    imagem_url VARCHAR(500), 
    autor_id INT DEFAULT 1, 
    FOREIGN KEY (autor_id) REFERENCES usuarios(id)
);

INSERT INTO conteudos_paginas (pagina, secao, titulo, conteudo_texto, imagem_url) VALUES
('lutas', 'hero', 'Desperte seu Guerreiro Interior', 'Conheça nossas modalidades de luta.', 'https://lh3.googleusercontent.com/aida-public/AB6AXuAk7ABUK43MKIs1ck1oSkSN1p3Mdxj6l5NgcQ5m_4oYlU6Np-DTz5tharJehazFG3B0ty2_IXuLCFFutriKqK09U41QRm2YAurNMWHbg1HSZ8FaGMLb9SIs6vFls-0QK7I51__gLcdH5psLzoW1_qDtz5QzWDwlLK8J0MAPd-J8LDw2UnG7GgODwkP6ZqIyPDn-Frg0K0NjHZg0EPAfOpDlysQcKR6Vpge2dp7Xh1APsuaSFTY-hfoqTXvq9tSQ0TnlI0PU-ny1x68'),
('home', 'hero', 'Transforme seu corpo, mude sua vida.', 'Equipamentos de ponta e aulas dinâmicas.', './videos/treino1.mp4'),
('home', 'features_header', 'O melhor para o seu treino', 'Estrutura completa e ambiente motivador.', NULL),
('home', 'classes_header', 'Nossas Aulas', 'Encontre a aula perfeita para seus objetivos.', NULL),
('home', 'cta', 'Pronto para Começar?', 'Agende uma aula experimental gratuita!', NULL),
-- Conteúdos da Página de Login
('login', 'header', 'Acesse sua conta', 'Bem-vindo de volta! Insira seus dados para continuar.', NULL),
('login', 'hero_image', 'Imagem Lateral Login', NULL, 'https://img.freepik.com/fotos-premium/homem-de-aptidao-muscular-esporte-malhando-na-academia_174475-125.jpg');

-- ==========================================================
-- 6. TREINOS
-- ==========================================================

DROP TABLE IF EXISTS grupos_musculares;
CREATE TABLE grupos_musculares (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slug VARCHAR(50) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    imagem_diagrama VARCHAR(255)
);

INSERT INTO grupos_musculares (slug, nome, imagem_diagrama) VALUES
('triceps', 'Treino de Tríceps', 'https://static.strengthlevel.com/images/exercises/tricep-pushdown/tricep-pushdown-800.jpg'),
('costas', 'Treino de Costas', 'https://static.strengthlevel.com/images/exercises/lat-pulldown/lat-pulldown-800.jpg'),
('peito', 'Treino de Peito', 'https://static.strengthlevel.com/images/exercises/chest-press/chest-press-800.jpg');

DROP TABLE IF EXISTS exercicios;
CREATE TABLE exercicios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    grupo_id INT,
    nome_exercicio VARCHAR(150) NOT NULL,
    descricao_execucao TEXT,
    FOREIGN KEY (grupo_id) REFERENCES grupos_musculares(id) ON DELETE CASCADE
);

INSERT INTO exercicios (grupo_id, nome_exercicio, descricao_execucao) VALUES
(1, 'Tríceps Pulley', 'Puxar a barra para baixo estendendo os braços com postura ereta.'),
(1, 'Tríceps Testa', 'Deitado, flexionar os cotovelos levando a barra em direção à testa.'),
(2, 'Puxada Frontal', 'Sentado, puxar a barra em direção ao peito, contraindo as escápulas.');exercicios