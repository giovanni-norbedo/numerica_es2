function [L, U] = lugauss(A)
    % LUGAUSS: fattorizzazione LU con MEG
    
    [n, m] = size(A);

    if not (n == m)
        error('matrice non quadrata');
    end

    L = eye(n);
    U = A;

    % MEG
    for k = 1:n-1
        for i = k+1:n
            L(i, k) = U(i, k) / U(k, k);
            
            for j = k:n
                U(i, j) = U(i, j) - L(i, k) * U(k, j);
            end
        end
    end
end