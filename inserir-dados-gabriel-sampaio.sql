/*Inserir meu usuários*/
INSERT INTO usuario (
    nome,
    email,
    senha,
    tipo_usuario,
    data_nascimento
) VALUES (
    'Gabriel',
    'gabriel.sampaiogbx@gmail.com',
    '1234',
    'aluno',
    '2009-03-07'
);
/*Inserir o Livro Memórias Póstumas de Brás Cubas*/
INSERT INTO livro (
    titulo,
    autor,
    editora,
    ano_publicacao,
    quantidade_total
) VALUES (
    'Memórias Póstumas de Brás Cubas',
    'Machado de Assis',
    'SESI',
    '2017',
    1
);

/*Empréstimo*/
INSERT INTO emprestimo (
    id_emprestimo,
    id_usuario,
    data_emprestimo,
    data_devolucao,
    status 
) VALUES (
    1,
    1,
    '2025-09-05',
    '2025-09-20',
    'Em uso'
);

/*Inserir itens empréstimo*/
INSERT INTO emprestimo_item (
    id_item,
    id_emprestimo,
    id_livro,
    quantidade 
) VALUES (
    1,
    1,
    1,
    1
)

/*Inserindo reserva*/
INSERT INTO reserva (
    id_reserva,
    id_usuario,
    id_livro,
    data_reserva,
    status
) VALUES (
    1,
    1,
    1,
    '2025-09-15',
    'Devolução efetuada'
)

