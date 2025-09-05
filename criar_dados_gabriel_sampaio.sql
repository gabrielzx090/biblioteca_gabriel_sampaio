/*Tabela de usuários*/
CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(200) NOT NULL,
    data_nascimento DATE
);

/*Tabela de livros*/
CREATE TABLE livro (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(200) NOT NULL,
    editora VARCHAR(200),
    ano_publicacao INT,
    isbn VARCHAR(20) UNIQUE,
    quantidade_total INT NOT NULL
);

/*Tabela de empréstimo*/
CREATE TABLE emprestimo (
    id_emprestimo SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    status VARCHAR(50),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

/*Tabela de empréstimo de item*/
CREATE TABLE emprestimo_item (
    id_item SERIAL PRIMARY KEY,
    id_emprestimo INT NOT NULL,
    id_livro INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_emprestimo) REFERENCES emprestimo(id_emprestimo),
    FOREIGN KEY (id_livro) REFERENCES livro(id_livro)
);

/*Tabela de reservas*/
CREATE TABLE reserva (
    id_reserva SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_livro INT NOT NULL,
    data_reserva DATE NOT NULL,
    status VARCHAR(50),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES livro(id_livro)
);
