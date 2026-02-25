function [probSpoiler, probNoSpoiler, wordsProbSpoiler, wordsProbNoSpoiler, uniqueWords] ...
        = trainNaiveBayes(dataFile, outputFile)

% trainNaiveBayes - Treina o classificador Naive Bayes para detetar spoilers.
%
% INPUTS:
%   dataFile   - String com o nome do ficheiro JSON que contém os dados de treino.
%   outputFile - String com o nome do ficheiro onde serão guardados os resultados.
%
% OUTPUTS:
%   probSpoiler        - Probabilidade de um comentário ser spoiler.
%   probNoSpoiler      - Probabilidade de um comentário não ser spoiler.
%   wordsProbSpoiler   - Vetor com probabilidades das palavras estarem presentes num comentário sabendo que este é um spoiler.
%   wordsProbNoSpoiler - Vetor com probabilidades das palavras estarem presentes num comentário sabendo que este não é um spoiler.
%   uniqueWords        - Lista de palavras únicas que aparecem frequentemente.


    %Vai buscar os dados no ficheiro json
    data = getJSONData(dataFile);
    threshold = 3;

    phrases = {data(:).text};

    % Calcula as palavras únicas que foram usadas 3 ou mais vezes
    uniqueWords = getFrequentWords(phrases, threshold);

    % Número total de comentários
    NComments = length(phrases);

    % Obtém dois cell arrays, um com os comentários que são spoilers e
    % outro com os que não são.
    spoilerIds = logical([data(:).is_spoiler]);
    spoilers = phrases(spoilerIds);
    noSpoilerIds = ~spoilerIds;
    noSpoilers = phrases(noSpoilerIds);

    % Calcula a probabilidade das frases seram spoiler ou não
    probSpoiler = length(spoilers) / NComments;
    probNoSpoiler = length(noSpoilers) / NComments;

    % Encontra as palavras únicas presentes nos spoilers
    spoilerWords = split(strjoin(spoilers, ' '));
    spoilerWords = spoilerWords(ismember(spoilerWords, uniqueWords));
    [uniqueSpoilerWords, ~, idx] = unique(spoilerWords);

    % Faz a contagem de cada palavra presente nos spoilers
    spoilerWordsCount = histcounts(idx, 1:length(uniqueSpoilerWords) + 1);

    % Coloca o número de vezes que cada palavra em uniqueWords esteve presente num spoiler
    wordsProbSpoiler = zeros(1, length(uniqueWords));
    for i = 1:length(uniqueSpoilerWords)
        wordsProbSpoiler(strcmp(uniqueWords, uniqueSpoilerWords(i))) = spoilerWordsCount(i);
    end

    % Calcula as probabilidades de cada palavra estar presente num 
    % comentário sabendo que este é um spoiler com o smoothing the Laplace
    wordsProbSpoiler = (wordsProbSpoiler + 1) / (length(uniqueWords) + length(spoilerWords));


    % Repete os últimos passos para quando não é um spoiler
    noSpoilerWords = split(strjoin(noSpoilers, ' '));
    noSpoilerWords = noSpoilerWords(ismember(noSpoilerWords, uniqueWords));
    [uniqueNoSpoilerWords, ~, idx] = unique(noSpoilerWords);
    noSpoilerWordsCount = histcounts(idx, 1:length(uniqueNoSpoilerWords) + 1);

    wordsProbNoSpoiler = zeros(1, length(uniqueWords));

    for i = 1:length(uniqueNoSpoilerWords)
        wordsProbNoSpoiler(strcmp(uniqueWords, uniqueNoSpoilerWords(i))) = noSpoilerWordsCount(i);
    end

    wordsProbNoSpoiler = (wordsProbNoSpoiler + 1) / (length(uniqueWords) + length(noSpoilerWords));

    % Guarda os valores num ficheiro para não terem de ser novamente
    % calculados numa próxima utilização.
    save(outputFile, 'probSpoiler', 'probNoSpoiler', 'wordsProbSpoiler', 'wordsProbNoSpoiler', 'uniqueWords');
end
