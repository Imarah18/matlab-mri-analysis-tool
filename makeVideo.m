function makeVideo(anatomy_array, cmap)

v = VideoWriter('MRI_video.avi'); %ai assisted since there was no toolbox to work with
open(v);

%New figurre window where MRI slices will be displayed
figure

%determine the number of slices in the MRI
numSlices = size(anatomy_array, 3);

%For loop that goes from the first slice to the last
for i = 1:numSlices
    slice = rot90(anatomy_array(:,:,i));

%Display the 2D slice, axis, colormap, and title addition 
    imagesc(slice)
    axis off
    colormap(cmap)
    title(['Slice ', num2str(i)])

%Display frame in the video
    frame = getframe(gcf); %ai assisted due to lack of toolbox function
    writeVideo(v, frame);
end

close(v)
disp('Video saved as MRI_video.avi')

end
