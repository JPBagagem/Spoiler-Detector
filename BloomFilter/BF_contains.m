function [res] = BF_contains(key, BF, k, seeds)
    % esta função verifica se um elemento está contido no bloom filter
    % key -> elemento a que vai ser verificado
    % BF -> Bloom Filter ao qual será aplicada a verificação
    % k -> nº de hash functions
    % seeds -> lista de sementes para a hash function

    n = length(BF);
    res = true;

    for i = 1:k
        index = mod(hashFunc(key, seeds(k)), n) + 1;

        if BF(index) == 0
            res = false;
            break
        end

    end

end
