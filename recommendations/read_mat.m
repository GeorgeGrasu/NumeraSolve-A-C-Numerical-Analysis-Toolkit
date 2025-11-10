function mat = read_mat(path)
  % Citește fișierul .csv
  data = csvread(path);
    
  % Exclude antetele de rând și coloană
  mat = data(2:end, 2:end);
end