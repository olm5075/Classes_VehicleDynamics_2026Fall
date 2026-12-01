clear; clc; close all;

% ---- System 1: 21/(s^2+3s+5) ----
analyze(21, 3, 5, 10, 'System 1');

% ---- System 2: 15/(s^2+4s+45) ----
analyze(15, 4, 45, 4, 'System 2');

function analyze(K, a, b, tend, name)
    % Model: y'' + a*y' + b*y = K*u, with u = 1 (unit step)
    f = @(t,x) [x(2); K - a*x(2) - b*x(1)];
    [t,x] = ode45(f, linspace(0,tend,10000), [0;0]);
    y = x(:,1);
    yss = K/b;                       % final value

    % Max overshoot
    [ymax,i] = max(y);
    Mp = (ymax - yss)/yss*100;       % percent
    tp = t(i);                       % peak time

    % Rise time (10% to 90% of final value)
    t10 = t(find(y >= 0.1*yss, 1));
    t90 = t(find(y >= 0.9*yss, 1));
    tr  = t90 - t10;

    % Settling time (±2%): last time response is outside the band
    idx = find(abs(y - yss) > 0.02*yss, 1, 'last');
    ts  = t(idx+1);

    % Print results
    fprintf('%s: Mp = %.2f%%, tp = %.3f s, tr = %.3f s, ts = %.3f s\n', ...
            name, Mp, tp, tr, ts);

    % Plot with annotations
    figure; plot(t,y,'b','LineWidth',1.5); hold on; grid on;
    title([name ': Step Response']); xlabel('Time (s)'); ylabel('y(t)');

    yline(yss,'k--');                          % final value
    yline(1.02*yss,'g:'); yline(0.98*yss,'g:'); % ±2% band

    % Peak -> max overshoot
    plot(tp,ymax,'ro','MarkerFaceColor','r');
    text(tp,ymax,sprintf('  Peak: Mp = %.1f%%, tp = %.2f s',Mp,tp));

    % 10% and 90% points -> rise time
    plot([t10 t90],[0.1*yss 0.9*yss],'ms','MarkerFaceColor','m');
    text(t90,0.9*yss,sprintf('  tr = %.2f s (10%%-90%%)',tr), ...
         'VerticalAlignment','top');

    % Settling time line
    xline(ts,'r--');
    text(ts,0.5*yss,sprintf('  ts = %.2f s (±2%%)',ts));
end