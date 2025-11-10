function mono = stereo_to_mono(stereo)
  mono = stereo;
  
  [linii, coloane] = size(stereo);

  mono = zeros(linii, 1);

  for i = 1:linii
    suma = 0;
    for j = 1:coloane
      suma = suma + stereo(i,j);
    endfor
    mono(i) = suma / coloane;
  endfor

  mono = mono / max(abs(mono));
endfunction

