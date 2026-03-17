function displaySlice(anatomy_array, sliceNum, cmap)
slice = rot90(anatomy_array(:,:,sliceNum)); % ai assisted for rotation syntax 
figure
imagesc(slice)
axis image off
colormap(cmap)
colorbar
title(['Slice ', num2str(sliceNum)])
end
