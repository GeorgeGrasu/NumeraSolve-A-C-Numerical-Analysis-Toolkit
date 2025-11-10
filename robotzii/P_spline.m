function y_interp = P_spline(coef, x, x_interp)
    % Numărul de intervale
    n = length(x) - 1;  
    
    % Inițializează vectorul de ieșire
    y_interp = zeros(size(x_interp));  
    
    % Parcurge fiecare punct care trebuie interpolat
    for j = 1:length(x_interp)
        % Găsește intervalul corespunzător pentru x_interp(j)
        for i = 1:n
            if x_interp(j) >= x(i) && x_interp(j) <= x(i+1)
                % Extrage coeficienții pentru intervalul curent
                a = coef(4*i-3);
                b = coef(4*i-2);
                c = coef(4*i-1);
                d = coef(4*i);
                
                % Calculează diferența (x_interp - xi)
                dx = x_interp(j) - x(i);
                
                % Evaluează polinomul spline pentru acest interval
                y_interp(j) = a + b*dx + c*dx^2 + d*dx^3;
                break;
            end
        end
    end
end
