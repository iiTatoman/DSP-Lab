clear; clc;

w = linspace(-%pi, %pi, 1000);

function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

// ------------------------- (a) x(n) = u(n) - u(n-6) -------------------------
na = 0:5;
xa = ones(1, 6);
Xa = dtft(xa, na, w);

// ------------------------- (f) x(n) = 2 - n/2, |n| <= 4 -------------------------
nf = -4:4;
xf = 2 - nf / 2;
Xf = dtft(xf, nf, w);

// ------------------------- (g) x(n) = {-2, -1, 0, 1, 2} -------------------------
ng = -2:2;
xg = [-2 -1 0 1 2];
Xg = dtft(xg, ng, w);

X = list(Xa, Xf, Xg);
names = ["(a)", "(f)", "(g)"];

f = scf(1); clf(f);
f.figure_size = [1000, 900];

for i = 1:3
    Xi = X(i);
    ph = atan(imag(Xi), real(Xi));
    ph(abs(Xi) < 1e-6) = %nan;

    subplot(3, 2, 2 * i - 1);
    plot(w / %pi, abs(Xi), "b-");
    xgrid();
    title("Magnitude spectrum " + names(i));
    xlabel("w / pi"); ylabel("|X(w)|");

    subplot(3, 2, 2 * i);
    plot(w / %pi, ph, "r-");
    xgrid();
    title("Phase spectrum " + names(i));
    xlabel("w / pi"); ylabel("phase (rad)");
end

xs2png(f, "4_9_spectra.png");

mprintf("Figure saved in %s\n", pwd());
