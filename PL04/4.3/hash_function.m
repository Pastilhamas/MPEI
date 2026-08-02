function hc = hash_function(valor, params, i)
    r = params(i).a;
    b = params(i).b;
    p = params(i).p;


    hc = mod(valor * r + b, p);
end