

% 1. Define folders and parameters
inputFolder = './input';   % Folder containing MET QC-LDPC files
outputFolder = './output'; % Folder where results will be saved
fileExtension = '*.txt';   % Change to '*.*' or '*.alist' if needed
copiesList =2:3:9;         % Coupling numbers

% Create output folder if it doesn't exist
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% 2. Get a list of all matching files in the input folder
fileList = dir(fullfile(inputFolder, fileExtension));

if isempty(fileList)
    error('No files matching "%s" found in "%s".', fileExtension, inputFolder);
end

% 3. Loop through every file and every numberOfCopies
for i = 1:length(fileList)
    % Construct full path for the input file
    inputFileName = fileList(i).name;
    from_block_proto = fullfile(inputFolder, inputFileName);
    
    % Extract the base file name without extension (e.g., 'matrix1' from 'matrix1.txt')
    [~, baseName, ~] = fileparts(inputFileName);
    
    for numberOfCopies = copiesList
        % Construct output filename: e.g., 'matrix1_2.txt'
        outputFileName = sprintf('%s_%d.txt', baseName, numberOfCopies);
        to_LDPCC_proto = fullfile(outputFolder, outputFileName);
        
        % Display progress in the Command Window
        fprintf('Processing: %s | Copies: %d -> %s\n', ...
                inputFileName, numberOfCopies, outputFileName);
        
        % Call your function
        h2tbldpcqc(from_block_proto, numberOfCopies, to_LDPCC_proto);
    end
end

disp('Batch processing complete!');

