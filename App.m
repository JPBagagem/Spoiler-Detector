function App()

    % Create the main UI figure
    fig = uifigure('Name', 'Detetor de Spoilers', 'Position', [500, 300, 500, 400]);

    % Title label
    titleLabel = uilabel(fig, ...
        'Text', 'Detetor de Spoilers de Filmes', ...
        'Position', [150, 350, 200, 30], ...
        'FontSize', 14, ...
        'HorizontalAlignment', 'center');

    % Movie Title Input
    movieLabel = uilabel(fig, ...
        'Text', 'Introduza o nome do filme (opcional):', ...
        'Position', [50, 300, 150, 30]);
    movieInput = uieditfield(fig, ...
        'Text', ...
        'Position', [200, 305, 250, 25]);

    % Review Input (Multi-line)
    reviewLabel = uilabel(fig, ...
        'Text', 'Introduza o seu comentário:', ...
        'Position', [50, 250, 150, 30]);
    reviewInput = uitextarea(fig, ...
        'Position', [200, 150, 250, 100]);

    % Analyze Button
    analyzeButton = uibutton(fig, ...
        'Text', 'Analisar comentário', ...
        'Position', [200, 100, 100, 30], ...
        'ButtonPushedFcn', @(btn, event) AnalyzeReview(movieInput.Value, reviewInput.Value, fig));

    % Result Label (initially empty)
    resultLabel = uilabel(fig, ...
        'Text', '', ...
        'Position', [50, 50, 400, 30], ...
        'FontSize', 12, ...
        'HorizontalAlignment', 'center', ...
        'WordWrap', 'on');

    % Store the resultLabel in the figure for later updates
    fig.UserData.resultLabel = resultLabel;
end

function AnalyzeReview(inputTitle, inputReview, fig)
    % Check if the review input is empty
    if isempty(inputReview) || length(strjoin(inputReview, ' ')) < 5
        uialert(fig, 'Por favor introduza uma review com pelo menos 5 caracteres.', 'Input Inválido');
        return;
    end

    % Convert inputs to lowercase for processing
    [title, review] = processInput(inputTitle, inputReview);

    disp(review)

    [spoiler, title] = spoilerDetector(title, review);

    % Access the result label stored in the figure
    resultLabel = fig.UserData.resultLabel;

    resultLabel.Text = 'analisando';

    % Update the result label based on the detection outcome
    if spoiler && ~isempty(title)
        resultLabel.Text = ['Esta review contém spoilers para o filme "' title '" !'];
        resultLabel.FontColor = [1, 0, 0]; % Red
    elseif spoiler
        resultLabel.Text = 'Esta review contém spoilers!';
        resultLabel.FontColor = [1, 0, 0]; % Red
    else
        resultLabel.Text = 'Esta review não contém spoilers.';
        resultLabel.FontColor = [0, 0.5, 0]; % Green
    end

end

function [titleOut, reviewOut] = processInput(title, review)

    titleOut = lower(title);
    reviewOut = lower(strjoin(review, ' '));

    % Mapeamento de caracteres com acento para sem acento
    accents = 'áàâãäéèêëíìîïóòôõöúùûüçñÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÇÑ';
    noAccents = 'aaaaaeeeeiiiiooooouuuucnAAAAAEEEEIIIIOOOOOUUUUCN';

    % Substitui os caracteres com acento pelos equivalentes sem acento
    for k = 1:length(accents)
        reviewOut(reviewOut == accents(k)) = noAccents(k);
    end

    % Remove a pontuação e outros caracteres não alfabéticos
    reviewOut = regexprep(reviewOut, '[^\w\s]', ''); % Remove tudo exceto letras e espaços
    
end
