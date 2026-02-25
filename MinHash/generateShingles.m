function shingles = generateShingles(review, shingleSize, maxShingles)

    % generateShingles - Gera shingles para o texto de um comentário.
    %
    % INPUTS:
    %   review      - Texto do comentário.
    %   maxShingles - Número máximo de shingles, caso não seja específicado
    %   este será o máximo de shingles possível com a review.
    %
    % OUTPUTS:
    %   shingles - Cell array com os shingles do comentário.

    % valor de max_shingles por defeito
    if nargin < 3
        maxShingles = length(review) - shingleSize + 1;
    end

    % obtem o tamanho total de shingles
    nShingles = min(maxShingles, length(review) - shingleSize + 1);

    % gera shingles para a review
    shingles = {1, nShingles};

    for s = 1:nShingles
        shingles{s} = review(s:s + shingleSize - 1);
    end

end
