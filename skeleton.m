function S = skeleton(D, T_lo, T_hi)

    % Normalize
    D = D ./ max(D(:));

    % Gradient magnitude
    [Dx, Dy] = gradient(D);
    G = sqrt(Dx.^2 + Dy.^2);
    G = G ./ max(G(:));

    % Low gradient score
    score = (1 - G) .* (D > 0);

    % Hysteresis threshold
    S0 = hysthresh(score, T_hi, T_lo);

    % Thin to 1 pixel
    S1 = bwmorph(S0, 'skel', Inf);

    % Remove small isolated components
    S2 = bwareaopen(S1, 15);

    % Remove spurs aggressively
    S  = bwmorph(S2, 'spur', 15);

end