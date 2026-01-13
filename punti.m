% (a)

A = hilb(8);

my_eps = 1e-12;

A(2, 1) = 2 * A(1, 1);
A(2, 2) = 2 * A(1, 2) - my_eps;

% (b)

x_vera = ones(8, 1);
b = A * x_vera;

% (c)

[L, U] = lugauss(A);
y = L \ b;
x = U \ y;

% (d)

format long e;
x

% (e)

res_rel = norm(b - A * x) / norm(b);
res_rel

err_rel = norm(x_vera - x) / norm(x_vera);
err_rel

% (f)

printf('\n\n\n');

% uso la funzione lu() di pivot
[L_pivot, U_pivot, P] = lu(A);
y_pivot = L_pivot \ (P * b);
x_pivot = U_pivot \ y_pivot;

x_pivot

res_rel_pivot = norm(b - A * x_pivot) / norm(b);
res_rel_pivot

err_rel_pivot = norm(x_vera - x_pivot) / norm(x_vera);
err_rel_pivot


% es 3

% Q: Perché il residuo relativo nel primo caso (LU senza pivoting) 
% non è dell’ordine della precisione di macchina?

% A: Il residuo relativo non è dell'ordine della precisione di macchina
% perché la matrice A è mal condizionata a causa delle modifiche apportate
% agli elementi, non c'è il pivoting per mitigare questo problema.
% Di conseguenza, essendo l'elemento A(2,2) molto piccolo (vicino a my_eps),
% i moltiplicatori calcolati durante l'eliminazione di Gauss diventano
% molto grandi, amplificando gli errori di arrotondamento e portando a
% una soluzione numerica imprecisa.

% Q: Com’è il residuo nel secondo caso (LU calcolata con pivoting per righe)?
% Perché l’errore non è dell’ordine della precisione di macchina 
% ma molto più grande?

% A: Usando il pivoting, il residuo relativo torna ad essere 
% dell'ordine della precisione di macchina (circa 10^-16). 
% L'errore relativo rimane comunque più grande della precisione di macchina
% a causa del mal condizionamento della matrice di Hilbert, che ha un 
% numero di condizionamento elevato.
