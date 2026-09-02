-- SELECT * FROM streaming;

-- UPDATE streaming 
-- SET nota = 10
-- WHERE nome = 'Seven';

-- UPDATE streaming 
-- SET nota = 10
-- WHERE nome = 'Mulan';

-- UPDATE streaming 
-- SET nota = 10
-- WHERE nome = 'Cinderela';

-- UPDATE streaming 
-- SET nota = 10
-- WHERE nome = 'Off Campus';

-- UPDATE streaming 
-- SET nota = 10
-- WHERE nome = 'Matrix';

-- DELETE FROM streaming WHERE nome = 'Liv e Maddie';
-- DELETE FROM streaming WHERE nome = 'Animais Fantásticos 2';
-- DELETE FROM streaming WHERE nome = 'O Verão Que Mudou Minha Vida';
-- DELETE FROM streaming WHERE nome = 'Bela Adormecida';
-- DELETE FROM streaming WHERE nome = 'A Bela e a Fera';

-- SELECT nome,nota
-- FROM streaming;

-- CREATE TABLE streaming(
--     id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--     nome VARCHAR (30) NOT NULL,
--     duracao INT NOT NULL,
--     nota INT NOT NULL 
-- );
--  INSERT INTO streaming (nome,duracao,nota)
--  VALUES 
--     ('Harry Potter 1',152, 8),
--     ('De Volta para o Futuro',116, 8),
--     ('Vingadores Ultimato',181, 8),
--     ('Homem-Aranha 3',148, 8),
--     ('Seven',127, 9),
--     ('Misery - Louca Obsessão',107, 8),
--     ('Tempo de Matar',149, 8),
--     ('Animais Fantásticos 2',142, 6),
--     ('Matrix',136, 9),
--     ('Vingadores',149, 8),
--     ('Devoradores de Estrelas',156, 8),
--     ('Tropa de Elite',115, 8),
--     ('Todos Menos Você',103, 6),
--     ('How I Met Your Mother',4576, 8),
--     ('Modern Family',5378, 8),
--     ('O Verão Que Mudou Minha Vida', 1275, 7.2),
--     ('Liv e Maddie', 1860, 6.4),
--     ('Off Campus', 405, 8.2),
--     ('Brooklyn Nine-Nine',3366, 8),
--     ('Mulan',87, 8),
--     ('Cinderela',74,7),
--     ('Bela Adormecida',75, 7),
--     ('A Bela e a Fera',129, 7),
--     ('A Pequena Sereia',83, 8),
--     ('A Princesa e o Sapo',97, 7),
--     ('Enrplados',100, 8),
--     ('Casamento Sangrento',95, 7),
--     ('O Poderoso Chefão', 175, 9),
--     ('Stand by Me', 89, 9),
--     ('O Poderoso Chefão 2', 202, 9);

-- SELECT * FROM streaming;
SELECT nome,nota
FROM streaming;