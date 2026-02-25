function data= getJSONData(filename)
    % Lê o conteúdo do ficheiro
    fileID = fopen(filename, 'r');
    rawData = fread(fileID, '*char')';
    fclose(fileID);
    
    % Descodifica o conteúdo do ficheiro JSON
    data = jsondecode(rawData);
end