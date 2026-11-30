clear; clc;

w = linspace(-%pi, %pi, 1000);

function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

// ------------------------- x1(n) = 0.1^n u(n) -------------------------
n1 = 0:30;
x1 = 0.1 .^ n1;
X1 = dtft(x1, n1, w);

X1_ref = 1 ./ (1 - 0.1 * exp(-%i * w));
mprintf("x1: max |X1 - X1_ref| = %e\n", max(abs(X1 - X1_ref)));

f1 = scf(1); clf(f1);
f1.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w / %pi, abs(X1), "b-");
xgrid();
title("Amplitude spectrum |X1(w)|");
xlabel("w / pi"); ylabel("|X1(w)|");

subplot(2, 1, 2);
plot(w / %pi, atan(imag(X1), real(X1)), "r-");
xgrid();
title("Phase spectrum of X1(w)");
xlabel("w / pi"); ylabel("phase (rad)");

xs2png(f1, "ex3_x1.png");

// ------------- x2(n) = delta(n)+delta(n-1)+delta(n-2)+delta(n-3) -------------
n2 = 0:3;
x2 = [1 1 1 1];
X2 = dtft(x2, n2, w);

X2_ref = exp(-%i * 1.5 * w) .* sin(2 * w) ./ sin(w / 2);
mprintf("x2: max |X2 - X2_ref| = %e\n", max(abs(X2 - X2_ref)));

ph2 = atan(imag(X2), real(X2));
ph2(abs(X2) < 1e-6) = %nan;

f2 = scf(2); clf(f2);
f2.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w / %pi, abs(X2), "b-");
xgrid();
title("Amplitude spectrum |X2(w)|");
xlabel("w / pi"); ylabel("|X2(w)|");

subplot(2, 1, 2);
plot(w / %pi, ph2, "r-");
xgrid();
title("Phase spectrum of X2(w)");
xlabel("w / pi"); ylabel("phase (rad)");

xs2png(f2, "ex3_x2.png");

mprintf("Figures saved in %s\n", pwd());
