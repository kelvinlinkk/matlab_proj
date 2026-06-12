function [v, u, ht] = comp_eig(G,p)
% This function computes left and right singular vectors and projection of data on 'eigenspace'
% p - The percentage of eigenvectors used. A scalar between 0 and 1.
% R - correlation matix, MxM, where M is training set size
% u - right singular vector matrix of size MxM
% v - left singular vector matrix, N^2xM, where N^2 - length of the data
% vector(128*128) and M is the number of training images
% ht - coefficient vector, projection of original data on singular vector
% space, use only p of the eigenvectors
%==========================================================================
% Please write your code here

%==========================================================================
    % compute correlation matrix
    R = G' * G;
    % compute right singular vectors
    [u, D] = eig(R);
    [~, sort_idx] = sort(diag(D), 'descend');
    u = u(:, sort_idx);
    % use computational cheaper way to compute left singular vectors
    v = G * u;
    v = v ./ vecnorm(v);
    % 'project' data
    k = max(1, round(p * size(v, 2)));
    ht = v(:, 1:k)' * G;
end
