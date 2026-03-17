function applyMask(anatomy_array, sliceNum, threshold)

    % Extract and rotate slice
    slice = rot90(anatomy_array(:,:,sliceNum));

    % Apply threshold mask
    maskedSlice = slice;
    maskedSlice(maskedSlice < threshold) = 0;

    % Display masked image
    figure
    imagesc(maskedSlice)
    axis image off
    colormap(gray)
    colorbar
    title(['Masked Slice ', num2str(sliceNum), ...
           ' (Threshold = ', num2str(threshold), ')'])

end
