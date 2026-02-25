function [title] = guessTitle(inputReview, allSpoilerReviews, MA, shingleSize, nhf, seeds, threshold, max_shingles)

% guessTitle    - Tenta advinhar o título do comentário classificado como spoiler, atravé do MinHash.
%
% INPUTS:
%   inputReview         - Comentário que foi classificado como spoiler.
%   allSpoilerReviews   - Struct que contém todos os spoilers presentes no 
%   ficheiro, tal como o título do filme.
%   MA                  - Matriz de assinaturas dos comentários.
%   nhf                 - Número de funções Hash usadas.
%   seeds               - Matriz com os vários valores para as diferentes. 
% funções de hash. 
%   threshold           - Valor mínimo de similaridade para o programa
%   advinhar o título.
%   max_shingles        - Valor máximo de Shingles
%
% OUTPUTS:
%   
%   title   - Título do filme obtido, se não se encontrou nenhum comentário
%   similar então este será "".

    title = '';

    if nargin < 9
        max_shingles = length(inputReview) - shingleSize + 1;
    end

    % Gera shingles para a review de input
    shinglesTest = cell(1);
    shinglesTest{1} = generateShingles(inputReview, shingleSize, max_shingles);

    % Calcula a matriz de assinaturas para a review de input
    MA_test = calculateSignaturesMH(shinglesTest, nhf, seeds);

    max = 0;
    id = 0;

    %Calcula as distâncias
    for i = 1:size(MA, 2)
        vi = sum(MA(:, i) == MA_test);
        dist = vi / nhf;

        % Atualiza a maior distância encontrada
        if dist > max && dist > threshold
            max = dist;
            id = i;
        end

    end

    % Retorna o título do filme cuja review teve maior distância
    if id > 0
        title = allSpoilerReviews(id).movie_title;
    end

end
