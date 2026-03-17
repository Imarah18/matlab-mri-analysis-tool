function saveSlice(anatomy_array, sliceNum, cmap)

% Get the selected slice and rotate it
slice = rot90(anatomy_array(:,:,sliceNum));

% Display the slice
figure
imagesc(slice)
axis off
colormap(cmap)
colorbar
title(['Slice ', num2str(sliceNum)])

% Create filename using slice number
filename = ['slice_', num2str(sliceNum), '.jpg'];

% Convert values to range 0–1 %ai assisted to fix code 
slice = slice - min(slice(:));
slice = slice ./ max(slice(:));

% Save image
imwrite(slice, filename); %ai assisted since i couldnt figure the code out

disp(['Saved ', filename])

end
