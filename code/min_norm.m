function [norm_val,det_img_idx] = min_norm(I, v, ht)
% Input
% v - left singular vector matrix, N^2 x M, where N^2 is length of the data
% (128x128)
% vector(128*128), M - training data set size
% ht - coefficient vector, projection of original data on singular vector space
% I - some image vector
% Output
% norm_val - the smallest distance
% det_img_idx - the closest point in training set -> detected image
%==========================================================================
% Please write your code here
%==========================================================================
    % project data on singular vector space
    k = size(ht, 1);
    hT = v(:, 1:k)' * I;
    % compute distance to each point
    distances = sum((ht - hT).^2, 1);
    % find smallest distance(norm_val) and index(det_img_idx) 
    [norm_val, det_img_idx] = min(distances);
    norm_val = sqrt(norm_val);
end