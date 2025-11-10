function x = oscillator(freq, fs, dur, A, D, S, R)
    % Calculate the total number of samples
    num_samples = dur * fs;

    % Create time vector
    t = (0:num_samples-1) / fs;

    % Generate the sine wave
    sine_wave = sin(2*pi*freq*t);

    % Compute the attack, decay, sustain, and release times
    attack_time = A * dur;
    decay_time = D * dur;
    sustain_time = S * dur;
    release_time = R * dur;

    % Compute the attack, decay, sustain, and release samples
    attack_samples = round(attack_time * fs);
    decay_samples = round(decay_time * fs);
    sustain_samples = round(sustain_time * fs);
    release_samples = round(release_time * fs);

    % Apply envelope
    envelope = ones(1, num_samples);
    envelope(1:attack_samples) = linspace(0, 1, attack_samples);
    envelope(attack_samples+1:attack_samples+decay_samples) = linspace(1, S, decay_samples);
    envelope(attack_samples+decay_samples+1:attack_samples+decay_samples+sustain_samples) = S;
    envelope(end-release_samples+1:end) = linspace(S, 0, release_samples);

    % Apply amplitude modulation
    x = sine_wave .* envelope;
endfunction
