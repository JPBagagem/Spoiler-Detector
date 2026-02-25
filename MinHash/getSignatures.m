function [MA, seedsMH, nhf, shingleSize, spoilers] = getSignatures(originFile, destinyFile)

% getSignatures - Obtém e guarda a matriz de assinaturas dos comentários que são spoiler do dataset.
%
% INPUTS:
%   originFile  - Ficheiro onde se encontram os comentários para os quais se calculará a matriz de assinaturas.
%   destinyFile - Ficheiro onde será guardada a matriz de assinaturas.
%
% OUTPUTS:
%   MA          - Matriz de assinaturas dos comentários.
%   seedsMH     - Matriz com os vários valores para as diferentes funções de hash.
%   nhf         - Número de funções Hash usadas.
%   shingleSize - Tamanho dos shingles usados.
%   spoilers    - Struct que contém todos os spoilers presentes no ficheiro, tal como o título do filme.


    % Lê conteúdos do ficheiro
    reviews = getJSONData(originFile);
    spoilers = getSpoilers(reviews);
    
    clear reviews

    % Obtem nº total de reviews com spoiler
    nSpoilers = length(spoilers);

    shingleSize = 5;

    % gera shingles para cada review
    shingles = cell(nSpoilers, 1);

    for r = 1:nSpoilers
        shingles{r} = generateShingles(spoilers(r).text, shingleSize);
    end

    nhf = 300; % nº de hash functions

    % Obtem os valores usados para calcular os hashcodes
    p = primes(10000);
    seedsMH = p(randperm(length(p), nhf));

    % É calculada a Matriz de Assinaturas
    MA = calculateSignaturesMH(shingles, nhf, seedsMH);

    % Esta é guardada para uma próxima utilização
    save(destinyFile, "MA", "seedsMH", "nhf", "shingleSize", "spoilers");
end
