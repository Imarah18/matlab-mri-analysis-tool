function plotMeans(anatomy_array, sliceNum)

    % Extract and rotate slice
    slice = rot90(anatomy_array(:,:,sliceNum));

    % Mean across X (columns)
    meanX = mean(slice, 1);
    semX = std(slice, 0, 1) / sqrt(size(slice,1)); %ai assisted for SEM calculation

    % Mean across Y (rows)
    meanY = mean(slice, 2);
    semY = std(slice, 0, 2) / sqrt(size(slice,2)); %ai assisted for SEM calculation

    % Plot mean across X
    figure
    errorbar(meanX, semX)
    xlabel('X dimension')
    ylabel('Mean pixel value')
    title(['Mean across X - Slice ', num2str(sliceNum)])

    % Plot mean across Y
    figure
    errorbar(meanY, semY)
    xlabel('Y dimension')
    ylabel('Mean pixel value')
    title(['Mean across Y - Slice ', num2str(sliceNum)])

end
