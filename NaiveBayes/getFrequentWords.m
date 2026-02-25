function uniqueWords = getFrequentWords(phrases, treshold)

% getFrequentWords - Devolve apenas as palavras que foram usadas o mesmo número de vezes ou mais do que o treshold.
%
% INPUTS:
%   phrases     - Conjunto dos comentários.
%   treshold    - Valor que define a partir de que número de utilizações as palavras serão excluídas.
%
% OUTPUTS:
%   uniqueWords - Conjunto de palavras únicas que não se repetem menos vezes que o valor do threshold.



    % Combina todas as frases numa string
    allText = strjoin(phrases, ' ');

    % Divide em um cell array de palavras
    words = split(allText);

    % Remove palavras vazias
    words = words(~cellfun('isempty', words));

    % Encontra as palavras únicas
    [uniqueWords, ~, idx] = unique(words);

    % Conta as repetições de cada palavra
    counts = histcounts(idx, 1:length(uniqueWords) + 1);
    % Retira todas as palavras que tiveram um número de repetições abaixo do threshold
    uniqueWords = uniqueWords(counts >= treshold);

end
