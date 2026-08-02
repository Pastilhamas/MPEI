function J = calc_dist_jaccard(Set, Nu)
    J = zeros(Nu, Nu); % array para guardar distaˆncias
    h = waitbar(0, 'Calculating');
    
    for n1 = 1:Nu
        waitbar(n1/Nu, h);
        for n2 = n1 + 1:Nu
            C1 = Set{n1};
            C2 = Set{n2};
            I = intersect(C1, C2);
            U = union(C1, C2);
            nI = length(I);
            nU = length(U);
            distanceJaccard = 1 - nI/nU;
            J(n1, n2) = distanceJaccard;
        end
    end
    
    delete(h);
end