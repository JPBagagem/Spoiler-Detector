function [is_spoiler, title] = spoilerDetector(title, review)

    addpath('./NaiveBayes');
    addpath('./BloomFilter');
    addpath('./MinHash');

    filename = "mat/bloom_filter.mat";

    if exist(filename, 'file')
        load(filename, "BF", "k", "seeds");
    else
        JSONFile = "data/movies.txt";
        [BF, k, seeds] = getFullBloomFilter(JSONFile, filename);
    end

    filename = "mat/wordsProbabilities.mat";

    if exist(filename, 'file')
        load(filename, "probNoSpoiler", "probSpoiler", "uniqueWords", "wordsProbNoSpoiler", "wordsProbSpoiler");
    else
        dataFile = "data/reviewsSimplified.json";
        [probSpoiler, probNoSpoiler, wordsProbSpoiler, wordsProbNoSpoiler, uniqueWords] = trainNaiveBayes(dataFile, filename);
    end

    filename = "mat/signatures.mat";

    if exist(filename, 'file')
        load(filename, "MA", "nhf", "seedsMH", "shingleSize", "spoilers");
    else
        dataFile = "data/reviewsSimplified.json";
        [MA, seedsMH, nhf, shingleSize, spoilers] = getSignatures(dataFile, ...
            filename);
    end

    if isempty(title) % para um título vazio ou nulo

        fprintf(1, "empty title!\n")

        % prevê se é spoiler usando Naïve Bayes
        is_spoiler = predictCategory(review, wordsProbSpoiler, wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);

        % se for spoiler, tenta adivinhar o título
        if is_spoiler
            title = guessTitle(review, spoilers, MA, shingleSize, nhf, seedsMH, 0.2);
        end

        return
    end

    if BF_contains(title, BF, k, seeds) %&& length(review) > 200

        % minhash para ver se é spoiler
        % is_spoiler = minhashSpoiler()

        fprintf("its in the bf!\n")

        similarity = checkSimilaratiesMinHash(review, title, MA, spoilers, nhf, shingleSize, seedsMH);

        fprintf(1, "minhash similarity: %f\n", similarity)

        is_spoiler = similarity > 0;

        if ~is_spoiler
            is_spoiler = predictCategory(review, wordsProbSpoiler, wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);
        end

    else

        % classificador de naive bayes para classificar spoiler
        % is_spoiler = naive bayes

        is_spoiler = predictCategory(review, wordsProbSpoiler, wordsProbNoSpoiler, probSpoiler, probNoSpoiler, uniqueWords);

    end

    rmpath('./NaiveBayes');
    rmpath('./BloomFilter');
    rmpath('./MinHash');
end
