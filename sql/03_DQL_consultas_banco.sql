SELECT
    v.Forma_pagamento, 
    COUNT(v.id_venda) AS Qtd_Vendas, 
    SUM(v.Valor_total) AS Faturamento_Total
FROM venda v
GROUP BY v.Forma_pagamento;

SELECT 
    f.Nome_Funcionario, 
    f.Cargo, 
    COUNT(m.id_manutencao) AS Qtd_Manutencoes, 
    SUM(m.Custo) AS Total_Gasto_Manutencao
FROM Manutencao m
JOIN Funcionario f ON m.fk_id_Funcionario = f.id_Funcionario
GROUP BY f.id_Funcionario, f.Nome_Funcionario, f.Cargo;

SELECT 
    c.CPF_cliente, 
    c.Nome, 
    e.Logradouro, 
    e.Cidade, 
    e.UF, 
    t.DDDnumero AS Telefone
FROM Cliente c
JOIN Endereco e ON e.fk_id_Cliente = c.id_Cliente
LEFT JOIN Telefone t ON t.fk_id_Cliente = c.id_Cliente
WHERE c.CPF_cliente = '12345678901';

SELECT 
    i.id_Item_acervo, 
    i.Nome_item, 
    i.Tipo, 
    i.Estado_conservacao, 
    m.Data_hora, 
    m.Descricao_problema, 
    m.Custo
FROM Item_acervo i
LEFT JOIN Manutencao m ON m.fk_id_Item_acervo = i.id_Item_acervo
WHERE i.id_Item_acervo = 1;

SELECT 
    v.id_venda, 
    c.Nome AS Nome_Cliente, 
    con.Marca, 
    con.Num_serie, 
    s.Hora_inicio, 
    s.Hora_fim, 
    s.Valor_Hora
FROM Sessao s
JOIN venda v ON s.fk_id_venda = v.id_venda
JOIN Cliente c ON v.fk_id_Cliente = c.id_Cliente
JOIN Console con ON s.fk_id_console = con.id_console;

SELECT 
    v.id_venda, 
    c.Nome AS Nome_Cliente, 
    p.Nome_Produto, 
    p.Preco_venda, 
    v.Data_hora
FROM venda_has_Produto vp
JOIN venda v ON vp.fk_id_venda = v.id_venda
JOIN Cliente c ON v.fk_id_Cliente = c.id_Cliente
JOIN Produto p ON vp.fk_id_produto = p.id_produto;
