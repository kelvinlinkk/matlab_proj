%% Initialize and constant configure
clear ;
close all;
addpath('../imgdata');
% please set parameters yourself
training_set_size = 1000; % training set size
num_test_img = 100; % number of testing images
num_test_each_img = 50; % how many time to test each image
testing_set_size = num_test_each_img*num_test_img; % testing set size
p_all = [1 0.1 0.01]; 
start_ID = 1223;    % first image name (don't change)
im_size = 128; % image size (don't change)

for idx_p = 1:length(p_all)
    p = p_all(idx_p);
    %% Processing training data
    % matrix G is concatenation of all training vectors
    G = load_set(start_ID,(start_ID + training_set_size - 1),im_size*im_size); % image set loading
    G_avg = mean(G, 2);
    G = G - repmat(G_avg, 1, training_set_size); % make input data zero-mean
    [v, u, ht] = comp_eig(G,p); % compute left and right singular vector matrices of input data
    % u - right singular vector, MxM, where M = size of your training data
    % v - left singular vector, N^2xM, where N = length of the data
    % vector(128*128), M is the number of training images
    % ht - coefficient vector, projection of original data on singular vector
    % space, use only p of the eigenvectors. (p is between 0 to 1)
    %% Face identification - 
    snr = -26:2:-8;
    prob_detect = zeros(size(snr));
    for i = 1:numel(snr)
        snr_idx = snr(i);
        fprintf('Now SNR:%d\n',snr_idx);
        detect_cnt = 0;
        total_cnt = 0;
        for j = start_ID:(start_ID + num_test_img - 1)
            fprintf('-Now Image:%d\n',j);
            I = load_img(j); %load testing image
            for test_idx = 1:num_test_each_img
                test_img = awgn(I, snr_idx, 'measured'); % add noise
                test_img = test_img - G_avg; % zero-mean testing image
                [norm_val, det_img_idx] = min_norm(test_img, v, ht);
                if det_img_idx + start_ID - 1 == j
                    detect_cnt = detect_cnt + 1; % count number of wrong identification
                end
                total_cnt = total_cnt + 1;
            end
        end
        prob_detect(i) = detect_cnt/total_cnt; 
    end
    %% Plot figure PDvsSNR figure
    figure;
    semilogy(snr,1 - prob_detect,'-b.');
    title(['Miss probability vs SNR (p = ' num2str(p) ')']);
    xlabel('SNR (dB)');
    ylabel('Miss probability');
    grid on;
    saveas(gcf, ['../docs/PDvsSNR_p' num2str(p) '.png']);
end
%% this is example on how you can view some image
%figure;
%id = start_ID;      % ID of the image you want to view
%I = load_img(id);    % Load image
%imagesc(reshape(I, im_size, im_size)'); colormap(gray(256)); % view image