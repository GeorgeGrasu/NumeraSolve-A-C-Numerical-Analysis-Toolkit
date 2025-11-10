function signal = low_pass(x, fs, cutoff_freq)
    % Efectuează transformata Fourier pe semnalul de intrare
    X_transformed = fft(x);

    % Calculează frecvențele pentru FFT
    num_samples = length(x);
    frequency_values = (0:num_samples-1) * fs / num_samples;

    % Creează un filtru de frecvență pentru FFT
    freq_filter = frequency_values <= cutoff_freq;

    % Aplică filtrul transformatei Fourier folosind înmulțirea element cu element
    X_filtered = X_transformed .* freq_filter';

    % Efectuează transformata Fourier inversă pentru a obține semnalul filtrat
    filtered_signal = ifft(X_filtered);

    % Normalizează semnalul rezultat
    normalized_signal = filtered_signal / max(abs(filtered_signal));

    % Returnează semnalul normalizat
    signal = normalized_signal;
end