function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
    review_mat = read_mat(path);
    % Preprocesează matricea pentru a elimina utilizatorii cu recenzii insuficiente
    preprocessed_mat = preprocess(review_mat, min_reviews);

    % Aplică Decompoziția Valorilor Singulare (SVD) pentru a extrage caracteristicile cheie
    [U, S, V] = svds(preprocessed_mat, num_features);
    liked_theme_vector = V(liked_theme, :);

    % Calculează similaritățile cosinus între tema preferată și toate celelalte teme
    for i = 1:size(V, 1) % Iterează prin teme
        similarities(i) = cosine_similarity(liked_theme_vector, V(i, :)');
    end
    [sorted_similarities, sorted_indices] = sort(similarities, 'descend');

    % Selectează primele teme ca recomandări
    recoms = sorted_indices(2:(1 + num_recoms));
end