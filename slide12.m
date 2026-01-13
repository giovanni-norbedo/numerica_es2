% matrice di Hilbert di ordine 12
H = hilb(12);

% risolvo il sistema lineare Hx = b
% x = [1, 1, ..., 1]^T
x_vera = ones(12, 1);
b = H * x_vera;
x = H \ b;

% visualizzo il risultato
fprintf('Soluzione calcolata:\n');
disp(x);

% numero di condizionamento della matrice di Hilbert
fprintf('\nNumero di condizionamento: %6.4e\n', cond(H));

% errore relativo e residuo relativo
errore_relativo = norm(x - x_vera) / norm(x_vera);
residuo_relativo = norm(b - H * x) / norm(b);

fprintf('Errore relativo: %6.4e\n', errore_relativo);
fprintf('Residuo relativo: %6.4e\n', residuo_relativo);