clc; clear;

load anatomy.mat
anatomy_array = array;
clear array

currentSlice = 70;      % default slice
threshold = 50;         % default threshold
cmap = 'gray';

while true
    choice = menu('MRI Viewer Menu', ...
        'Select slice', ...
        'Display slice', ...
        'Histogram of pixel values', ...
        'Mean pixel values (X & Y)', ...
        'Apply threshold mask', ...
        'Change colormap', ...
        'Save image', ...
        'Create video',...
        'Quit');

    switch choice
        case 1
            currentSlice = selectSlice(size(anatomy_array,3));

        case 2
            displaySlice(anatomy_array, currentSlice, cmap);

        case 3
            plotHistogram(anatomy_array, currentSlice);

        case 4
            plotMeans(anatomy_array, currentSlice);

       case 5
            threshold = input('Enter threshold value: ');
            applyMask(anatomy_array, currentSlice, threshold);

        case 6
            cmap = input('Enter colormap name (e.g., gray, jet, hot): ','s');

        case 7
            saveSlice(anatomy_array, currentSlice, cmap);

        case 8 
            makeVideo(anatomy_array, cmap);

        otherwise
            disp('Exiting program.')
            break;
    end
end
