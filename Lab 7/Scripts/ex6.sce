clc;

function y = circconv_fft(x, h)
    if length(x) <> length(h) then
        error("x and h must have the same length");
    end
    y = real(ifft(fft(x) .* fft(h)));
endfunction

function y = circconv_direct(x, h)
    N = length(x);
    if length(h) <> N then
        error("x and h must have the same length");
    end
    y = zeros(1, N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1) + x(m+1) * h(modulo(n-m+N, N) + 1);
        end
    end
endfunction

g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
y1 = circconv_fft(g, h);
y2 = circconv_direct(g, h);
mprintf("Test 1 (4-point signals)\n");
mprintf("  using fft : %s\n", strcat(msprintf("%8.4f\n", y1')', " "));
mprintf("  direct    : %s\n", strcat(msprintf("%8.4f\n", y2')', " "));
mprintf("  max difference = %g\n\n", max(abs(y1 - y2)));

N = 16;
rand("seed", 1);
x = rand(1, N);
v = rand(1, N);
z1 = circconv_fft(x, v);
z2 = circconv_direct(x, v);
mprintf("Test 2 (random, N = %d)\n", N);
mprintf("  max difference = %g\n", max(abs(z1 - z2)));

n = 0:N-1;
scf(0); clf();
plot2d3(n, z2);
plot(n, z2, "bo");
plot(n, z1, "r+");
a = gca(); a.data_bounds = [-0.5, 0; N-0.5, 1.15*max(z2)];
xlabel("n"); ylabel("y(n)");
title("Circular convolution of two random 16-point signals");
