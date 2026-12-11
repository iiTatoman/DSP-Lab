clc;

rand("seed", 3);
x = rand(1, 126);
g = rand(1, 126);

y1 = conv(x, g);

X = fft([x zeros(1, 120)]);
G = fft([g zeros(1, 120)]);
y2 = real(ifft(X .* G));

X = fft([x zeros(1, 125)]);
G = fft([g zeros(1, 125)]);
y3 = real(ifft(X .* G));

X = fft([x zeros(1, 130)]);
G = fft([g zeros(1, 130)]);
y4 = real(ifft(X .* G));

L = length(y1);
mprintf("Correct length of linear convolution = %d\n\n", L);
mprintf("Method 1: length = %d\n", length(y1));
mprintf("Method 2: length = %d, max error = %g\n", length(y2), max(abs(y2 - y1(1:length(y2)))));
mprintf("Method 3: length = %d, max error = %g\n", length(y3), max(abs(y3 - y1)));
mprintf("Method 4: length = %d, max error = %g, extra = %g\n", length(y4), max(abs(y4(1:L) - y1)), max(abs(y4(L+1:$))));

e2 = abs(y2 - y1(1:length(y2)));
mprintf("\nMethod 2 error, first 8 samples:\n");
mprintf("%s\n", strcat(msprintf("%7.3f\n", e2(1:8)')', " "));
mprintf("y1(247:251) = %s\n", strcat(msprintf("%7.3f\n", y1(247:251)')', " "));

n = 0:19;
scf(0); clf();
plot2d3(n, e2(1:20));
plot(n, e2(1:20), "ro");
a = gca(); a.data_bounds = [-0.5, 0; 19.5, 1.4];
xlabel("n"); ylabel("error");
title("Method 2: |y2(n) - y1(n)| for the first 20 samples");
