close all; clear; clc;

% Read binary image
I = imread('./binary_images/hand.png');
%I = imread('./binary_images/bagel.png');
%I = imread('./binary_images/cat1.png');
%I = imread('./binary_images/cow1.png');
%I = imread('./binary_images/dog2.png');
%I = imread('./binary_images/donkey1.png');
%I = imread('./binary_images/fox1.png');
%I = imread('./binary_images/keyhole.png');
%I = imread('./binary_images/mushroom.png');


I = logical(I);

% ---- 1. Heat-based skeleton ----
t = 0.5;
T_hi = 0.27;
T_lo = 0.17;

D = heat_dist(double(I), t);
S_heat = skeleton(D, T_lo, T_hi);

% ---- 2. bwskel ----
S_bw = bwskel(I);

% ---- 3. Zhang-Suen ----
S_zs = zhang_suen(I);

% ---- Display ----
figure;
imshow([I, S_heat, S_bw, S_zs]);
title('Original | Heat-based | bwskel | Zhang-Suen');