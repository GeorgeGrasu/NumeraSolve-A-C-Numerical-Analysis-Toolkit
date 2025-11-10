function coefficients = spline_c2(x, y)
    num_intervals = length(x) - 1;
    interval_lengths = diff(x);
    
    % Inițializează matricea sistemului și vectorul termenilor liberi
    system_matrix = zeros(4 * num_intervals, 4 * num_intervals);
    rhs_vector = zeros(4 * num_intervals, 1);
    
    % si(xi) = yi, i = 0 : n - 1
    for i = 1:num_intervals
        system_matrix(i, 4 * i - 3 : 4 * i) = [1, 0, 0, 0];
        rhs_vector(i) = y(i);
    end
    
    % s_n-1(xn) = yn
    system_matrix(num_intervals + 1, 4 * num_intervals - 3 : 4 * num_intervals) = [1, interval_lengths(num_intervals), interval_lengths(num_intervals)^2, interval_lengths(num_intervals)^3];
    rhs_vector(num_intervals + 1) = y(end);
    
    % si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1
    for i = 1:num_intervals - 1
        system_matrix(num_intervals + 1 + i, 4 * i - 3 : 4 * i) = [1, interval_lengths(i), interval_lengths(i)^2, interval_lengths(i)^3];
        system_matrix(num_intervals + 1 + i, 4 * i + 1 : 4 * i + 4) = [-1, 0, 0, 0];
    end
    
    % si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1
    for i = 1:num_intervals - 1
        system_matrix(2 * num_intervals + i, 4 * i - 3 : 4 * i) = [0, 1, 2 * interval_lengths(i), 3 * interval_lengths(i)^2];
        system_matrix(2 * num_intervals + i, 4 * i + 1 : 4 * i + 4) = [0, -1, 0, 0];
    end
    
    % si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1
    for i = 1:num_intervals - 1
        system_matrix(3 * num_intervals + i - 1, 4 * i - 3 : 4 * i) = [0, 0, 2, 6 * interval_lengths(i)];
        system_matrix(3 * num_intervals + i - 1, 4 * i + 1 : 4 * i + 4) = [0, 0, -2, 0];
    end
    
    % s0''(x0) = 0
    system_matrix(4 * num_intervals - 1, 3 : 4) = [2, 0];
    
    % s_n-1''(x_n) = 0
    system_matrix(4 * num_intervals, 4 * num_intervals - 1 : 4 * num_intervals) = [2, 6 * interval_lengths(num_intervals)];

    % Rezolvă sistemul liniar pentru coeficienți
    coefficients = system_matrix \ rhs_vector;
end