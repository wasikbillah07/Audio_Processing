clear all
close all
clc

% PCM Audio Encoding and Decoding with Quantization and SNR Calculation
% through AWGN Channel

% Load an analog audio signal (Replace 'input_audio.wav' with your audio file)
[y, fs] = audioread('Test.wav');

% Define an array of bit depths for quantization
bitDepths = [8];  
 
% Initialize variables to store SNR values
snrValues = zeros(1, length(bitDepths));

% Initialize figure for plotting
figure;

for i = 1:length(bitDepths)
    bitDepth = bitDepths(i);
    maxAmplitude = 2^(bitDepth-1) - 1; % Maximum amplitude for the given bit depth

    % PCM Encoding
    yEncoded = round(y * maxAmplitude); % Scale the audio signal to match the bit depth


% Add AWGN (Additive White Gaussian Noise) to the decoded signal
SNR_dB = 1; % Adjust the SNR as needed
noise = randn(size(yEncoded)); % Generate Gaussian noise
noisePower = 10^(-SNR_dB/10);
yEncodedWithNoise = yEncoded + sqrt(noisePower) * noise;

    % PCM Decoding
    yDecoded = yEncodedWithNoise / maxAmplitude; % Scale the encoded signal back to the original range

    % Calculate Signal-to-Noise Ratio (SNR)
    snrValues(i) = snr(y, yDecoded);

    % Create subplots to display the original and decoded audio signals
    subplot(length(bitDepths), 2, (i-1)*2+1);
    plot(y);
    title(['Original Audio Signal - Bit Depth: ', num2str(bitDepth)]);
    xlabel('Time');
    ylabel('Amplitude');
    axis tight;
    
    subplot(length(bitDepths), 2, (i-1)*2+2);
    plot(yDecoded);
    title(['Decoded Audio Signal - Bit Depth: ', num2str(bitDepth)]);
    xlabel('Time');
    ylabel('Amplitude');
    axis tight;
end

% Display SNR values
disp('SNR values for different bit depths:');
disp(snrValues);

% Play the decoded audio with noise
sound(yDecoded, fs);