addpath('./NaiveBayes');
addpath('./BloomFilter');
addpath('./MinHash');
%%

filename = "mat/bloom_filter.mat";

if exist(filename, 'file')
    load(filename);
else
    JSONFile = "data/movies.txt";
    [BF, k, seeds] = getFullBloomFilter(JSONFile, filename);
end

filename = "mat/wordsProbabilities.mat";

if exist(filename, 'file')
    load(filename);
else
    dataFile = "data/reviewsSimplified.json";
    [probSpoiler, probNoSpoiler, wordsProbSpoiler, wordsProbNoSpoiler, ...
         uniqueWords] = trainNaiveBayes(dataFile, filename);
end

filename = "mat/signatures.mat";

if exist(filename, 'file')
    load(filename);
else
    dataFile = "data/reviewsSimplified.json";
    [MA, seedsMH, nhf, shingleSize, spoilers] = getSignatures(dataFile, ...
        filename);
end

%%

testdata = getJSONData("data/reviewsTestSimplified.json");
dataSize = length(testdata);
NaiveWright = 0;
BFPositives = 0;
MHWright = 0;
MHGuesses = 0;

for i = 1:length(testdata)

    if BF_contains(testdata(i).movie_title, BF, k, seeds)
        BFPositives = BFPositives + 1;
        similarity = checkSimilaratiesMinHash(testdata(i).text, ...
            testdata(i).movie_title, MA, spoilers, nhf, shingleSize, seedsMH);

        if similarity > 0
            MHWright = MHWright + testdata(i).is_spoiler;
            MHGuesses = MHGuesses + 1;
            continue;
        end

    end

    result = predictCategory(testdata(i).text, wordsProbSpoiler, ...
        wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);
    NaiveWright = NaiveWright + (result == testdata(i).is_spoiler);
end

naiveAccuracy = NaiveWright / (dataSize - MHGuesses);
MHAccuracy = MHWright / MHGuesses;
accuracy = (NaiveWright + MHWright) / dataSize;

%% testing minhash for guessing title accuracy
NaiveWright = 0;
MHWright = 0;
nPredictedSpoilers = 0;
threshold = 0.3;

for i = 1:length(testdata)

    result = predictCategory(testdata(i).text, wordsProbSpoiler, ...
        wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);
    NaiveWright = NaiveWright + (result == testdata(i).is_spoiler);

    if result
        nPredictedSpoilers = nPredictedSpoilers + 1;
        title = guessTitle(testdata(i).text, spoilers, MA, shingleSize, nhf, seedsMH, threshold);

        if isempty(title)
            MHWright = MHWright + ~ismember(testdata(i).movie_title, {spoilers(:).movie_title});
        else

            MHWright = MHWright + strcmp(title, testdata(i).movie_title);
        end

    end

end

naiveAccuracy = NaiveWright / dataSize;
MHAccuracy = MHWright / nPredictedSpoilers;

fprintf(1, "MinHash accuracy: ")
disp(MHAccuracy)

rmpath('./NaiveBayes');
rmpath('./BloomFilter');
rmpath('./MinHash');
