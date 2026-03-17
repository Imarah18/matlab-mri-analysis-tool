function plotHistogram(anatomy_array, sliceNum)

    % Extract and rotate the selected slice
    slice = rot90(anatomy_array(:,:,sliceNum)); % ai assisted 
   

    % Create histogram
    figure
    histogram(slice(:))
    xlabel('Pixel Value')
    ylabel('Number of Pixels')
    title(['Histogram of Slice ', num2str(sliceNum)])

end
