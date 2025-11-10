function similarity = cosine_similarity(A, B)
  % Calculează produsul scalar al celor două vectori coloană
  dot_product = sum(A .* B);

  % Calculează normele celor două vectori coloană
  norm_A = A / norm(A);
  norm_B = B / norm(B);

  % Calculează similaritatea cosinus
  similarity = dot(norm_A, norm_B);
end
