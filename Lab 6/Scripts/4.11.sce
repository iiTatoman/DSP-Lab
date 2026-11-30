clear; clc;

// ------------------------- x(n) = {1, 0, -1, 2, 3}, x(0) = 2 -------------------------
n = -3:3;
x = [1 0 -1 2 3 0 0];
xr = x($:-1:1);
xe = (x + xr) / 2;
xo = (x - xr) / 2;

// ------------------------- y(n) = -j xo(n) + xe(n+2) -------------------------
ny = -5:3;
y = zeros(1, length(ny));
y(3:9) = y(3:9) - %i * xo;
y(1:7) = y(1:7) + xe;
mprintf("y(n), n = -5..3:\n");
disp(y);

w = linspace(-%pi, %pi, 1000);
X = x * exp(-%i * n' * w);
Y_ref = imag(X) + real(X) .* exp(%i * 2 * w);
Y = y * exp(-%i * ny' * w);
mprintf("max |Y - Y_ref| = %e\n", max(abs(Y - Y_ref)));

f = scf(1); clf(f);
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot2d3(ny, real(y));
plot(ny, real(y), "bo");
e = gce();
e.children.clip_state = "off";
xgrid();
title("Real part of y(n)");
xlabel("n"); ylabel("Re y(n)");
a = gca();
a.data_bounds = [-6, 0; 4, 2.5];
a.tight_limits = "on";
a.x_ticks = tlist(["ticks", "locations", "labels"], (-6:4)', string((-6:4)'));

subplot(2, 1, 2);
plot2d3(ny, imag(y));
plot(ny, imag(y), "ro");
xgrid();
title("Imaginary part of y(n)");
xlabel("n"); ylabel("Im y(n)");
a = gca();
a.data_bounds = [-6, -2.5; 4, 2.5];
a.tight_limits = "on";
a.x_ticks = tlist(["ticks", "locations", "labels"], (-6:4)', string((-6:4)'));
