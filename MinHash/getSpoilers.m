function spoilers = getSpoilers(reviews)

% getSpoilers - Obtém todos os comentários que são spoilers e os títulos dos respetivos filmes.
%
% INPUTS:
%   reviews  - Struct que contém vários spoilers presentes no ficheiro, 
%   tal como o título do filme e se são spoilers ou não.
%
% OUTPUTS:
%   spoilers - Struct que contém todos os spoilers presentes no ficheiro, 
%   tal como o título do filme.


    % Verifica se o Struct reviews não está vazio
    if isempty(reviews) || ~isstruct(reviews)
        error('Input must be a non-empty array of structures.');
    end

    % Seleciona apenas os comentários que são spoilers e posteriormente
    % remove o campo que indica que estes são spoilers
    spoilers = rmfield(reviews(logical([reviews(:).is_spoiler])), 'is_spoiler');

end
