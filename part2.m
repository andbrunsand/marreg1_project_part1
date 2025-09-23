% gust
kappa_gust = 0.003;
L = 1800;
Fs = 50;
Nf = 400;
T = 300;
fmax = 2;

S = @(f) (4 * kappa_gust * L * Ubar_10) ./ (2 + (L.*f./Ubar_10).^2).^(5/6);

f = linspace(0, fmax, Nf+1);
f = f(2:end);                    
df = f(2)-f(1);    

rng(1);
phi = 2*pi*rand(Nf,1);
t  = (0:1/Fs:T).';

A = sqrt(2 * S(f) * df);
C = 2*pi*(t * f) + phi.';
%U_gust = sum(A.' .* cos(C), 2);
U_gust = sum(A .* cos(C), 2);