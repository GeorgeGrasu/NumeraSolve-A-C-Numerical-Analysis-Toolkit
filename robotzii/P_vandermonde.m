function y_interp = P_vandermonde(coef, x_interp)
    % Determină gradul polinomului
    degree = length(coef) - 1;

    % Inițializează vectorul de valori interpolate y
    y_interp = zeros(length(x_interp), 1);

    % Calculează valorile interpolate
    for i = 1:length(x_interp)
        % Inițializează valoarea interpolată pentru punctul curent x_interp
        interpolated_value = 0;
        for j = 0:degree
            % Adaugă contribuția coeficientului j la valoarea interpolată
            interpolated_value = interpolated_value + coef(j+1) * power(x_interp(i), j);
        end
        % Atribuie valoarea interpolată calculată la indexul corespunzător din y_interp
        y_interp(i) = interpolated_value;
    end
end