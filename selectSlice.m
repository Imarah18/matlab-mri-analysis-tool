function sliceNum = selectSlice(maxSlices)

prompt = ['Enter slice number (1 to ', num2str(maxSlices), '): '];
sliceNum = input(prompt);

% Make sure slice number is valid
if sliceNum < 1
    sliceNum = 1;
elseif sliceNum > maxSlices
    sliceNum = maxSlices;
end

end
