w = logspace(-2, 3, 1000);          % rad/s
G1 = 20 ./ ((1j*w).^2 + 9*(1j*w) + 12);
G2 = 15 ./ ((1j*w).^2 + 8*(1j*w) + 120);

bodeplot_manual(w, G1, 'System 1');
bodeplot_manual(w, G2, 'System 2');

function bodeplot_manual(w, G, name)
    figure;
    subplot(2,1,1); semilogx(w, 20*log10(abs(G))); grid on;
    ylabel('Magnitude (dB)'); title(['Bode Plot: ' name]);
    subplot(2,1,2); semilogx(w, unwrap(angle(G))*180/pi); grid on;
    ylabel('Phase (deg)'); xlabel('Frequency (rad/s)');
end
