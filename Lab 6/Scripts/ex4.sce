clear; clc;

w = linspace(-%pi, %pi, 1000);

// ------------- y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n) -------------
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

N = 100;
d = [1 zeros(1, N - 1)];
h = zeros(1, N);
h(1) = d(1);
h(2) = d(2) - 0.1 * h(1);
for k = 3:N
    h(k) = d(k) - 0.1 * h(k - 1) - 0.2 * h(k - 2);
end

n = 0:N - 1;
H_num = h * exp(-%i * n' * w);
mprintf("h(0..5) = %s\n", sci2exp(h(1:6)));
mprintf("max |H_num - H| = %e\n", max(abs(H_num - H)));

f = scf(1); clf(f);
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w / %pi, abs(H), "b-");
xgrid();
title("Amplitude spectrum |H(w)|");
xlabel("w / pi"); ylabel("|H(w)|");

subplot(2, 1, 2);
plot(w / %pi, atan(imag(H), real(H)), "r-");
xgrid();
title("Phase spectrum of H(w)");
xlabel("w / pi"); ylabel("phase (rad)");

xs2png(f, "ex4_H.png");

mprintf("Figure saved in %s\n", pwd());
