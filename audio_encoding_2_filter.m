% PCM Audio Encoding and Decoding with Quantization and SNR Calculation through AWGN Channel

clear all
close all
clc

% Loading an analog audio signal
[y, fs] = audioread('Test.wav');   %tune fs

% Bit depths for quantization
bitDepths = [4 8 16]; %no of binary digits used for encoding, if it is 8, then no of levels is 2^8 = 256 levels
 
% Variables to store SNR values
snrValues = zeros(1, length(bitDepths)); %creating an array of zeroes

% Initializing figure for plotting
figure;

for i = 1:length(bitDepths)
    bitDepth = bitDepths(i);
    maxAmplitude = 2^(bitDepth-1) - 1; %1 bit for sign of amplitude, and the rest 7 bits for quantis, maxAmplitude=(2^7)-1= 127

    % PCM Encoding
    yEncoded = round(y * maxAmplitude); % Scaling the audio signal to match the bit depth

% Adding AWGN to the decoded signal
SNR_dB = 0.0001; % Adjust the SNR as needed
noise = randn(size(yEncoded)); % Generate Gaussian noise
noisePower = 10^(-SNR_dB/10); %db=10log(Ps/ Pn) =>dB=-10log(Pn/Ps); noise power in watt
yEncodedWithNoise = yEncoded + sqrt(noisePower) * noise;

% Applying a simple moving average filter(low pass filter, Impulse Response Filter) to remove noise
filterOrder = 4; % Adjust the filter order as needed
b = (1/filterOrder) * ones(1, filterOrder);
a = 1;
yEncodedWithNoiseFiltered = filter(b, a, yEncodedWithNoise);

    % PCM Decoding
    yDecoded_filtered = yEncodedWithNoiseFiltered / maxAmplitude; % Scale the encoded signal back to the original range
    yDecoded = yEncodedWithNoise / maxAmplitude; % Scale the encoded signal back to the original range
    % Calculate Signal-to-Noise Ratio (SNR)
    snrValues(i) = snr(y, yDecoded); %analog input

    % Create subplots to display the original and decoded audio signals
    subplot(length(bitDepths), 3, (i-1)*3+1);
    plot(y);
    title(['Original Audio Signal - Bit Depth: ', num2str(bitDepth)]);
    xlabel('Time');
    ylabel('Amplitude');
    axis tight;
    
    subplot(length(bitDepths), 3, (i-1)*3+2);
    plot(yDecoded);
    title(['Decoded Audio Signal - Bit Depth: ', num2str(bitDepth)]);
    xlabel('Time');
    ylabel('Amplitude');
    axis tight;

    subplot(length(bitDepths), 3, (i-1)*3+3);
    plot(yDecoded_filtered);
    title(['Decoded Audio Signal(filtered) - Bit Depth: ', num2str(bitDepth)]);
    xlabel('Time');
    ylabel('Amplitude');
    axis tight;
end

% Displaying SNR values
disp('SNR values for different bit depths:');
disp(snrValues);

% Playing the decoded audio with noise
sound(yDecoded, fs);
% sound(yDecoded,fs);