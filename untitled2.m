w = logspace(-3, 1, 500);            % rad/s
G = 3 ./ (10*1j*w + 2);              % G(jw)
mag = 20*log10(abs(G));              % dB
ph  = angle(G)*180/pi;               % degrees

figure;
subplot(2,1,1); semilogx(w, mag); grid on;
ylabel('Magnitude (dB)'); title('Bode Plot of G(s) = 3/(10s+2)');
xline(0.2,'r--');                    % corner frequency

subplot(2,1,2); semilogx(w, ph); grid on;
ylabel('Phase (deg)'); xlabel('Frequency (rad/s)');
xline(0.2,'r--');