/*Listar usuários*/

SELECT * FROM usuario;
/*Usuários disponíveis*/
SELECT count(id_usuario) AS usuarios_quantidade FROM usuario;
/*Quantidade de livros pedidos*/
SELECT count(id_livro) AS quantidade_total FROM livro;
/*Listar quantidade de reservas*/
SELECT * FROM reserva;
/*Listar quantidade de reservas de um usuário*/
SELECT * FROM reserva WHERE id_usuario = 1;
