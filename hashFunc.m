function h = hashFunc(shingle, seed)

% Algoritmo DJB31MA presente no resumo Introduction to Randomized 
% Algorithms IV de João Madeira adaptado da linguagem C
% hashFunc  - Calcula um hashcode para cada Shingle.
%
% INPUTS:
%   shingle     - Shingle ao qual será aplicado a função Hash.
%   hf          - Número da função Hash a ser aplicada.
%   R           - Matriz com vários coeficientes usada para calcular o hashcode.
%   p           - Constante que define o maior valor possível para o hashcode gerado.
%
% OUTPUTS:
%   
%   h   - Hashcode devolvido.

    h = seed;

    key = double(shingle);

    for i = 1:length(key)
        h = mod(31 * h + key(i), 32749);
    end
end
