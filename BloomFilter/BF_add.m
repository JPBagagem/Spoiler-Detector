function [BF] = BF_add(key, BF, k, seeds)
    % esta função adiciona um elemento ao bloom filter
    % key -> elemento a ser adicionado
    % BF -> Bloom Filter ao qual será adicionado o elemento
    % k -> nº de hash functions
    % seeds -> lista de sementes para a hash function

    n = length(BF);

    for i = 1:k
        hashValue = hashFunc(key, seeds(k)); % aplicação da hash function
        index = mod(hashValue, n) + 1; % certifica que o valor obtido está está entre 1 e n
        BF(index) = 1;
    end

end
