clc;

function y = linconv_fft(x, h)
    Lx = length(x);
    Lh = length(h);
    L = Lx + Lh - 1;
    xp = [x, zeros(1, L - Lx)];
    hp = [h, zeros(1, L - Lh)];
    y = real(ifft(fft(xp) .* fft(hp)));
endfunction

x = [1 2 3];
h = [1 -1 2 4 0.5];
y1 = linconv_fft(x, h);
y2 = conv(x, h);
mprintf("Test 1: length(x) = %d, length(h) = %d\n", length(x), length(h));
mprintf("  linconv_fft : %s\n", strcat(msprintf("%7.3f\n", y1')', " "));
mprintf("  conv        : %s\n", strcat(msprintf("%7.3f\n", y2')', " "));
mprintf("  max difference = %g\n\n", max(abs(y1 - y2)));

rand("seed", 2);
a = rand(1, 20);
b = rand(1, 7);
z1 = linconv_fft(a, b);
z2 = conv(a, b);
mprintf("Test 2: length(a) = %d, length(b) = %d\n", length(a), length(b));
mprintf("  length of result = %d (conv gives %d)\n", length(z1), length(z2));
mprintf("  max difference = %g\n", max(abs(z1 - z2)));

n = 0:length(z2)-1;
scf(0); clf();
plot2d3(n, z2);
plot(n, z2, "bo");
plot(n, z1, "r+");
ax = gca(); ax.data_bounds = [-1, 0; length(z2), 1.15*max(z2)];
xlabel("n"); ylabel("y(n)");
title("Linear convolution of a 20-point and a 7-point random signal");
