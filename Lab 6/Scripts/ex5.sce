clear; clc;

w = linspace(-%pi, %pi, 1000);

// ------------- h(n) = delta(n) + delta(n-1), x(n) = 0.5^n u(n) -------------
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

N = 50;
n = 0:N - 1;
x = 0.5 .^ n;
h = [1 1];
y = conv(h, x);
y = y(1:N);

y_ref = 3 * 0.5 .^ n;
y_ref(1) = 1;
mprintf("y(0..4) = %s\n", sci2exp(y(1:5)));
mprintf("max |y - y_ref| = %e\n", max(abs(y - y_ref)));

Y_num = y * exp(-%i * n' * w);
mprintf("max |Y_num - Y| = %e\n", max(abs(Y_num - Y)));

f = scf(1); clf(f);
f.figure_size = [1000, 900];

subplot(3, 2, 1);
plot(w / %pi, abs(X), "b-");
xgrid();
title("Amplitude spectrum |X(w)|");
xlabel("w / pi"); ylabel("|X(w)|");

subplot(3, 2, 2);
plot(w / %pi, atan(imag(X), real(X)), "r-");
xgrid();
title("Phase spectrum of X(w)");
xlabel("w / pi"); ylabel("phase (rad)");

subplot(3, 2, 3);
plot(w / %pi, abs(H), "b-");
xgrid();
title("Amplitude spectrum |H(w)|");
xlabel("w / pi"); ylabel("|H(w)|");

subplot(3, 2, 4);
plot(w / %pi, atan(imag(H), real(H)), "r-");
xgrid();
title("Phase spectrum of H(w)");
xlabel("w / pi"); ylabel("phase (rad)");

subplot(3, 2, 5);
plot(w / %pi, abs(Y), "b-");
xgrid();
title("Amplitude spectrum |Y(w)|");
xlabel("w / pi"); ylabel("|Y(w)|");

subplot(3, 2, 6);
plot(w / %pi, atan(imag(Y), real(Y)), "r-");
xgrid();
title("Phase spectrum of Y(w)");
xlabel("w / pi"); ylabel("phase (rad)");

xs2png(f, "ex5_spectra.png");

mprintf("Figure saved in %s\n", pwd());
