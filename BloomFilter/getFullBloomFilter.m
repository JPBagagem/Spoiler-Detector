function [BF, k, seeds] = getFullBloomFilter(originFile, destinyFile)

    % Esta função obtem o Bloom Filter com parâmetros ideais que será utilizado na aplicação conjunta

    % Lê o ficheiros
    fileID = fopen(originFile, 'r');
    % Verifica se o ficheiro pode ser aberto
    if fileID == -1
        error('File cannot be opened.');
    end

    movies = {}; % Inicializa um cell array para guardar os nomes dos filmes
    movieId = 1;

    while ~feof(fileID)
        movies{movieId} = fgetl(fileID);
        movieId = movieId + 1;
    end

    fclose(fileID); % Fecha o ficheiro

    % Obtem o número de elementos que serão adicionados
    n_el = length(movies);

    % Obtem o tamanho ideal para o filtro de bloom
    desired_fp_rate = 1e-3;
    n =- round((n_el * log(desired_fp_rate)) / (log2(2) ^ 2));

    % Obtem o número de hash functions ideal
    k = round(n / n_el * log(2));

    % Gera seeds aleatórias para a função de hash
    p = primes(10000);
    seeds = p(randperm(length(p), k));

    % Inicializa o Bloom Filter e armazena os titúlos de todos os filmes nele
    BF = BF_init(n);

    for el = 1:n_el
        BF = BF_add(movies{el}, BF, k, seeds);
    end

    % Guarda o Bloom Filter e o nº de hash functions num ficheiro .mat
    save(destinyFile, 'BF', 'k', 'seeds');
end
