% Este programa foi utilizado para testar o Classificador de Naïve Bayes

filename = "../mat/wordsProbabilities.mat";
% Carrega o ficheiro com os valores pré-calculados que são neccessários 
% para a utilização do Classificador de Naïve Bayes , caso contrário,
% vai cálcula-los e guardá-los
if exist(filename, 'file')
    load(filename);
else
    dataFile = "../data/reviewsSimplified.json";
    [probSpoiler, probNoSpoiler, wordsProbSpoiler, wordsProbNoSpoiler, ...
         uniqueWords] = trainNaiveBayes(dataFile, filename);
end

addpath("../");
% Vai buscar a data para testar
testdata = getJSONData("../data/reviewsTestSimplified.json");
rmpath("../")
%Nsamples=5;
Nsamples=10;
testdataSize=length(testdata);
% Calcula-se o tamanho de cada amostra a ser usada
sampleSize=floor(testdataSize/Nsamples);
% Matriz com as métricas usadas para avaliar a preformance do classificador
% Linhas : 1-Precisão, 2-Recall, 3-F1
metrics=zeros(3, Nsamples);
% Permuta aleatóriamente os comentários para evitar que este fiquem com uma
% ordem específica
testdata=testdata(randperm(dataSize, dataSize));
for sample=1:Nsamples
    % Vais buscar os comentários que pertencem a esta amostra
    sampleData=testdata((sample-1)*sampleSize+1:(sample)*sampleSize);
    % Matriz com os resultados, a primeira linha representa os resultados
    % falsos e a segunda os verdadeiros. A primeira coluna são os valores
    % negativos e a segunda os positivos.
    results = zeros(2, 2);
    
    for i = 1:length(sampleData)
    
        % Prevê uma classe
        result = predictCategory(sampleData(i).text, wordsProbSpoiler, ...
            wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);
        
        % Incrementa um ao valor da matriz mais indicado
        results((result == sampleData(i).is_spoiler)+1, result+1) = ...
            results((result == sampleData(i).is_spoiler)+1, result+1) + 1;
    end
    % Calcula a Precisão
    metrics(1, sample)=results(2,2)/(results(2,2)+results(1,2));
    % Calcula o Recall
    metrics(2, sample)=results(2,2)/(results(2,2)+results(1,1));
    % Calcula F1
    metrics(3, sample)=2*metrics(1, sample)*metrics(2, sample)/...
        (metrics(1, sample)+metrics(2, sample));
end
metrics

% Demonstra um gráfico com as várias amostras e as respetivas métricas
plot(1:Nsamples, metrics)
xlabel("Nº de Amostras")
ylim([0.5,0.9])
legend("Precisão", "Recall", "F1")
title("Resultados para amostras mais pequenas")