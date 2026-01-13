A = [15  6  8 11;
      6  6  5  3;
      8  5  7  6;
     11  3  6 9];

% verifico la simmetria
if isequal(A, A')
    fprintf('A simmetrica\n\n');
else
    fprintf('A non simmetrica\n\n');
end

% A_i x = b_i
% A_i = A^i
% i = 1,2,3
% b_i = A_i * ones(4,1)

% 14 cifre significative

for i = 1:3
    fprintf('------------------------------\n\n');

    A_i = A^i;
    b_i = A_i * ones(4,1);
    x_i = A_i \ b_i;
    
    fprintf('> i = %d\n\n', i);

    for j = 1:4
        fprintf('x_%d = %.14e\n', j, x_i(j));
    end
    fprintf('\n');

    % autovalori

    autovalori = eig(A_i);
    lambda_max = max(autovalori);
    lambda_min = min(autovalori);
    fprintf('lambda_max = %.14e\n', lambda_max);
    fprintf('lambda_min = %.14e\n\n', lambda_min);

    kappa = lambda_max / lambda_min;
    fprintf('cond(A^%d) = %.14e\n', i, kappa);

    err_rel = norm(x_i - ones(4,1)) / norm(ones(4,1));
    fprintf('errore relativo = %.14e\n\n', err_rel);
end

% al crescere di i, cond(A^i) aumenta esponenzialmente
% di conseguenza aumenta anche l'errore relativo
% questo poiché gli autovalori di A_i sono gli autovalori di A elevati a i
% in numero di condizionamento cresce e il sistema
% diventa sempre più instabile, rendendo la soluzione meno accurata