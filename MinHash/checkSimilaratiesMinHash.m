function maxSimilarity = checkSimilaratiesMinHash(review, movie, MA, spoilers, nhf, k, seeds, threshold)

% checkSimilaratiesMinHash - Verifica se o comentário é parecido a algum dos comentários que são spoiler do dataset do mesmo filme.
%
% INPUTS:
%   review      - Comentário do qual se quer verificar a presença de comentários similares a este.
%   movie       - Título do filme do comentário.
%   MA          - Matriz de assinaturas dos comentários.
%   spoilers    - Struct que contém todos os spoilers presentes no ficheiro, tal como o título do filme.
%   nhf         - Número de funções Hash usadas.
%   k           - Tamanho dos shingles usados.
%   seeds       - Matriz com os vários valores para as diferentes funções de hash.
%   threshold   - Valor mínimo de similiridade que a função poderá devolver.
%
% OUTPUTS:
%   
%   maxSimilarity - Devolve o maior valor de similaridade encontrado, se 
%   este for nulo, é porque não existe nenhum comentário similar.

    % Se o valor de threshold não for passado este é definido como 0.3
    if nargin < 8
        threshold = 0.4;
    end

    % Gera os shingles do comentário
    shingles = generateShingles(review, k);
    NShingles = length(shingles);
    % Vai buscar à matriz de assinaturas, apenas os valores que
    % correspondem às assinaturas de spoilers com o mesmo filme que este
    % comentários
    movieMA = MA(:, strcmp({spoilers.movie_title}, movie));
    hashcodes = zeros(1, NShingles);
    signature = zeros(nhf, 1);
    
    % Calcula a assinatura do comentário
    for hf = 1:nhf
        
        % Calcula um hashcode para cada Shingle
        for i = 1:NShingles
            hashcodes(i) = hashFunc(shingles{i}, seeds(hf));
        end

        % Adiciona apenas o menor hashcode
        minHash = min(hashcodes);
        signature(hf) = minHash;

    end

    similarities = zeros(1, length(movieMA));
    id = 1;

    % Calcula a similiridade do comentário com os spoilers
    for line = 1:size(movieMA, 2)
        vi = sum(signature == movieMA(:, line));
        similarity = vi / nhf;
        
        % Se a similiridade for maior que o limiar, adiciona-o ao array
        if similarity > threshold
            similarities(line) = similarity;
            id = id + 1;
        end

    end

    % Se no final o array estiver vazios é porque o comentário não é
    % parecido com nenhum spoiler e por isso devolve 0.
    if isempty(similarities)
        maxSimilarity = 0;
        return
    end
    
    % Obtem o máximo da similaridade
    maxSimilarity = max(similarities);

end
