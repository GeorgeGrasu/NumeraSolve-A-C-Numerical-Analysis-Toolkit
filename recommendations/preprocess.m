function reduced_mat = preprocess(mat, min_reviews)
    % Obține numărul de rânduri (utilizatori) și coloane (teme) în matrice
    [num_users, num_themes] = size(mat);
    
    % Inițializează o listă pentru a stoca indicii utilizatorilor cu suficiente recenzii
    indices_to_keep = [];
    
    % Iterează peste fiecare utilizator
    for i = 1:num_users
        % Numără numărul de recenzii pentru utilizatorul curent
        num_reviews = 0;
        for j = 1:num_themes
            if mat(i, j) > 0
                num_reviews = num_reviews + 1;
            end
        end
        
        % Dacă numărul de recenzii pentru utilizatorul curent este cel puțin min_reviews, adaugă indicele în listă
        if num_reviews >= min_reviews
            indices_to_keep = [indices_to_keep, i];
        end
    end
    
    % Păstrează doar rândurile corespunzătoare utilizatorilor selectați
    reduced_mat = mat(indices_to_keep, :);
end