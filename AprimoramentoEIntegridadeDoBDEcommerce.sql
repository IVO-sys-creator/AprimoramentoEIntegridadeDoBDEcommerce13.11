-- TABELA USUARIOS
ALTER TABLE Usuarios
	-- O CPF é único e usado para busca. Adicionamos um índice UNIQUE.add
    ADD UNIQUE INDEX idx_cpf (cpf),
    -- O nome é usado para buscas comuns e ordenação.
    ADD INDEX idx_nome (nome);
    
    -- TABELA ENDERECOS
    -- A coluna cliente_id será uma FK, mas também adicionamos um índice nela para otimizar JOINs.
    ALTER TABLE Enderecos
		ADD INDEX idx_fk_Endereco_Usuario (cliente_id);
        
	-- TABELA CATEGORIAS
	-- O nome da categoria deve ser único para evitar duplicidade.
	ALTER TABLE Categorias
		ADD UNIQUE INDEX idx_nome_Categorias (nome);
	
    -- TABELA PRODUTOS
    -- A coluna cliente_id será uma FK, ma também adicionamos um índice para otimizar as JOINs.
    ALTER TABLE Produtos
		ADD INDEX idx_fk_Produto_Categorias (categorias_id);
	
    -- TABELA Pedidos
    ALTER TABLE Pedidos
		ADD INDEX idx_fk_Pedido_Usuario (cliente_id);
        
	-- TABELA ITENS_PEDIDOS
    -- Ìndices para as duas FKs para otimizar os JOINs
    ALTER TABLE Itens_Pedidos
    ADD INDEX idx_fk_Itens_Pedido (pedido_id),
    ADD INDEX idx_fk_Itens_Produto (produto_id);
    
    -- TABELA ENDERECOS -> USUARIOS (Um usuário tem N endereços)
    ALTER TABLE Enderecos
		ADD CONSTRAINT fk_Endereco_Usuario
        FOREIGN KEY (cliente_id) REFERENCES Usuarios(id);
        
	-- TABELA PRODUTOS -> CATEGORIAS (Uma categoria tem N produtos)
    ALTER TABLE Produtos
		ADD CONSTRAINT fk_Produto_Categorias
        FOREIGN KEY (Categoria_id) REFERENCES Categorias(id);
	
    -- TABELA PEDIDOS -> USUARIOS (Um usuário tem N pedidos)
    ALTER TABLE Pedidos
		ADD CONSTRAINT fk_Pedido_Usuario
        FOREIGN KEY (cliente_id) REFERENCES Usuarios(id);
        
	-- TABELA ITENS_PEDIDOS -> PEDIDOS
    -- Cada item do pedido se refere a um pedido existente.
    ALTER TABLE Itens_Pedidos
		ADD CONSTRAINT fk_Itens_Pedidos
        FOREIGN KEY (Pedido_id) REFERENCES Pedidos(id);
	
    -- TABELA ITENS_PEDIDOS -> PRODUTOS
    -- Cada item do pedido se refere a um produto existente.
    ALTER TABLE Itens_Pedidos
		ADD CONSTRAINT fk_Item_Produto
        FOREIGN KEY (Produto_id) REFERENCES Produtos(id);
    
    
            
		