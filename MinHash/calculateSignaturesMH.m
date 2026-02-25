function signatures = calculateSignaturesMH(shingles, nhf, seeds)

% calculateSignaturesMH - Calcula as assinaturas de MinHash para cada conjunto de shingles.
%
% INPUTS:
%   shingles    - Conjunto de shingles para o qual se vai calcular as assinaturas.
%   nhf         - Número de funções Hash usadas.
%   seeds       - Matriz com os vários valores para as diferentes funções de hash.
%
% OUTPUTS:
%   shingles - Cell array com os shingles do comentário.

    % Obtem o nº total de shingles
    numSets = length(shingles);

    % Inicializa matriz de assinaturas
    signatures = zeros(nhf, numSets);

    for hf = 1:nhf

        for s = 1:numSets

            minHash = 32749;
            shingleSet = shingles{s};
            % Calcula o hashcode para cada shingle
            for i = 1:length(shingleSet)
                h = hashFunc(shingleSet{i}, seeds(hf));
            % Este atualiza o valor do minhash apenas se o novo hashcode
            % for menor do que o minHash atual
                if h < minHash
                    minHash = h;
                end

            end

            signatures(hf, s) = minHash;
        end

    end

end
