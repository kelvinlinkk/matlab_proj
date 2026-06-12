function G = load_set(begin_ID, end_ID, vec_length)
% This function loads data set from begin_ID to end_ID, with specified size
% from specified location
% vec_length is length of image vector
% matrix G is concatenation of all training vectors
%==========================================================================
% Please write your code here
%==========================================================================
num_images = end_ID - begin_ID + 1;
G = zeros(vec_length, num_images);
for i = begin_ID:end_ID
    G(:, i - begin_ID + 1) = load_img(i);
end

end