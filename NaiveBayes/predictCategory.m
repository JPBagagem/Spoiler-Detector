function predictedCategory = predictCategory(text, probsWordsSpoiler, ...
    probsWordsNoSpoiler, PSpoiler, PNoSpoiler, uniqueWords)

% predictCategory - Utiliza o classificador Naive Bayes para prever se o comentário é um spoiler ou não.
%
% INPUTS:
%   text                - Texto do comentário.
%   probsWordsSpoiler   - Vetor com probabilidades das palavras estarem presentes num comentário sabendo que este é um spoiler.
%   probsWordsNoSpoiler - Vetor com probabilidades das palavras estarem presentes num comentário sabendo que este não é um spoiler.
%   PSpoiler            - Probabilidade de um comentário ser spoiler.
%   PNoSpoiler          - Probabilidade de um comentário não ser spoiler.
%   uniqueWords         - Lista de palavras únicas que aparecem frequentemente.
%
% OUTPUTS:
%   predictedCategory   - Categoria prevista através do Classificador de Naive Bayes (0 como não sendo Spoiler e 1 como Spoiler).

    % A probabilidade deste comentário ser cada classe começa como o 
    % logaritmo da probabilidade à priori do comentário ser de cada classe
    probSubjectSpoiler = log(PSpoiler);
    probSubjectNoSpoiler = log(PNoSpoiler);
    % Retira as palavras usadas com pouca frequência no dataset de treino
    [~, validWordIds] = ismember(split(lower(text)), uniqueWords);

    for wordId = validWordIds'

        if wordId == 0
            continue
        end
        % Adiciona o logaritmo da probabilidade da palavra existir sabendo 
        % qual a classe da frase
        probSubjectSpoiler = probSubjectSpoiler + log(probsWordsSpoiler(wordId));
        probSubjectNoSpoiler = probSubjectNoSpoiler + log(probsWordsNoSpoiler(wordId));
    end

    % Dependendo da probabilidade mais alta do comentário ser dessa classe 
    % é atribuído essa classe
    if probSubjectSpoiler > probSubjectNoSpoiler
        predictedCategory = 1;
    else
        predictedCategory = 0;
    end

end
