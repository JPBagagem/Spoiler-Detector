% Este programa foi utilizado para testar o Classificador de Naïve Bayes

% Carrega o ficheiro com os valores pré-calculados que são necessários 
% para a utilização do MinHash , caso contrário, vai cálcula-los e 
% guardá-los
filename = "../mat/signatures.mat";

if exist(filename, 'file')
    load(filename);
else
    dataFile = "../data/reviewsSimplified.json";
    [MA, seedsMH, nhf, shingleSize, spoilers] = getSignatures(dataFile, ...
        filename);
end

addpath("../");
% Vai buscar a data para testar
testdata = getJSONData("../data/reviewsTestSimplified.json");

Nsamples=4;
testdataSize=length(testdata);
% Calcula-se o tamanho de cada amostra a ser usada
sampleSize=floor(testdataSize/Nsamples)
FPs=zeros(1,Nsamples);
TPs=zeros(1,Nsamples);
NTitleGuessed=zeros(1,Nsamples);
CorrectTitles=zeros(1,Nsamples);
% Permuta aleatóriamente os comentários para evitar que este fiquem com uma
% ordem específica
testdata=testdata(randperm(dataSize));
for sample=1:Nsamples
    % Vais buscar os comentários que pertencem a esta amostra
    sampleData=testdata((sample-1)*sampleSize+1:(sample)*sampleSize);
    % Matriz com os resultados, a primeira linha representa os resultados
    % falsos e a segunda os verdadeiros. A primeira coluna são os valores
    % negativos e a segunda os positivos.
    
    for i = 1:length(sampleData)
      
        if sampleData(i).is_spoiler
            % Prevê um título
            result = guessTitle(sampleData(i).text, spoilers, MA, ...
                shingleSize, nhf, seedsMH, 0.2);
            if ~isempty(result)
                NTitleGuessed(sample) = NTitleGuessed(sample) + 1;
                CorrectTitles(sample) = CorrectTitles(sample) + strcmp(result, ...
                    sampleData(i).movie_title);
            end

        end
        
        result = checkSimilaratiesMinHash(sampleData(i).text, ...
            sampleData(i).movie_title, MA, spoilers, nhf, shingleSize, seedsMH);
        if result>0
            if sampleData(i).is_spoiler
                TPs(sample)=TPs(sample)+1;
            else
                FPs(sample)=FPs(sample)+1;
            end
        end
        
    end
end
%%
FPs
TPs
NTitleGuessed
CorrectTitles
rmpath("../")