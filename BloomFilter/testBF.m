% Lê o ficheiro
fileID = fopen("data/movies.txt", 'r');

if fileID == -1
    error('File cannot be opened.');
end

movies = {}; % Inicializa um cell array para guardar os nomes dos filmes
movieId = 1;

while ~feof(fileID)
    movies{movieId} = fgetl(fileID);
    movieId = movieId + 1;
end

fclose(fileID);

% Número de elementos adicionados
n_el = length(movies);
n = 2:30; % Tamanho do Bloom Filter

FPR = zeros(1, length(n));
TFPR = zeros(1, length(n));

for i = 1:length(n)
    fp = 0; % Falsos positivos
    N = n(i) * n_el; % Tamanho do Bloom Filter
    k = round((N / n_el) * log(2)); % Número ideal de funções hash

    U = round(N * 1.25); % Número de chaves para testar falsos positivos
    random_keys = generate_keys(U, 10, 25);

    % Gera seeds aleatórias
    p = primes(10000);
    seeds = p(randperm(length(p), k));

    % Inicializa o Bloom Filter
    BF = BF_init(N);

    % Adiciona os elementos ao Bloom Filter
    for el = 1:n_el
        BF = BF_add(movies{el}, BF, k, seeds);
    end

    % Verifica falsos positivos
    for u = 1:U

        if BF_contains(random_keys{u}, BF, k, seeds)
            fp = fp + 1;
        end

    end

    % Calcula FPR e TFPR
    FPR(i) = fp / U;
    TFPR(i) = (1 - exp(-k * n_el / N)) ^ k;
end

% Plot aprimorado
figure('Name', 'False Positive Rate in Relation to Bloom Filter Size');
plot(n .* n_el, FPR, '-o', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'Measured FPR');
hold on;
plot(n .* n_el, TFPR, '--s', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'Theoretical FPR');

% Adiciona título, rótulos e legendas
title('False Positive Rate vs Bloom Filter Size', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Bloom Filter Size (n)', 'FontSize', 12);
ylabel('False Positive Rate (FPR)', 'FontSize', 12);
legend('show', 'Location', 'northeast');
grid on;
box on;
ylim([0, 0.6])
hold off;

% Função para gerar strings aleatórias
function [keys] = generate_keys(N, i_min, i_max)
    abc = ['a':'z', ' '];
    num_chars = length(abc);
    keys = cell(1, N);

    for i = 1:N
        key_size = randi([i_min, i_max]);
        keys{i} = abc(randi(num_chars, 1, key_size));
    end

end
