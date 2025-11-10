function coef = vandermonde(x_values, y_values)
    % Inițializează matricea Vandermonde
    V_matrix = ones(length(x_values), length(x_values));

    % Construcția matricei Vandermonde
    for i = 1:length(x_values)
        for j = 2:length(x_values)
            V_matrix(i, j) = x_values(i)^(j-1);
        end
    end

    % Rezolvă pentru coeficienți folosind divizia matricială
    coef = V_matrix \ y_values;
end