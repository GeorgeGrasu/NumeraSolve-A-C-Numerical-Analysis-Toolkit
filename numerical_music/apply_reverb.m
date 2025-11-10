function signal = apply_reverb(signal, impulse_response)
    % Asigură-te că răspunsul la impuls este mono
    impulse_mono = stereo_to_mono(impulse_response);
    
    % Efectuează convoluția între semnal și răspunsul la impuls
    reverb_signal = fftconv(signal, impulse_mono);
    
    % Normalizează semnalul rezultat
    max_value = max(abs(reverb_signal));
    signal = reverb_signal / max_value;
end
