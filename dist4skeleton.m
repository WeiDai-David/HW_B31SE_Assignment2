
close all; clear all; clc;

I = double(imread('./binary_images/hand.png'));
se = ones(3,3); % structural element
Ie = imerode(I,se); % erdoed binary image
Id = imdilate(I,se); % dilated  binary image
% Ib = I&~Ie; % boundary
Ib = Id&~I; % boundary
% Ib = edge(I,"canny"); % boundary via edge detection
%
t = 0.5; % t>=0.5 is a user-specified parameter for the heat_dist function
% 
T_hi = 0.27;
T_lo = 0.17;
%T_hi = 0.3; % these are two user-specified hysteresis thresholding 
%T_lo = 0.2; % parameters used to achieve a better connectivity
% Possibly better results can be achieved with 
% different values of T_hi and T_lo 
%
D = heat_dist(I,t); % a smooth approximation of the dist function
[Dx, Dy] = gradient(D); % gardient of the smooth dist function
G = sqrt(Dx.*Dx + Dy.*Dy); % magnitue of the gradient of smooth dist
S = skeleton(D, T_lo, T_hi);
% figure,imshow([D./max(D(:)),S,bwskel(im2bw(I))]),
figure,imshow([I,Ib,D./max(D(:)),S]),
title('2D shape, shape boundary, smooth dist fun, its gradient, skeleton');
% imwrite([I,Ib,D./max(D(:)),S],'result.png')

