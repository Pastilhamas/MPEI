tic

file= "u.data"
[Set,users,Nu] = create_set(file)
Set
Nu

%%
toc
tic
%ex 1, 2 e 3
J = calc_dist_jaccard(Set,Nu);


% ex 4
% inicializar hash function
%p = 1234567;
%nfh = 200;
%v.a = randi([1 p-1],1,nfh);
%v.b = randi([1 p-1],1,nfh);
%v.p = p;
%J = criar_matriz_distancias_usando_MinHash (Set,Nu,nfh,v)

save("distanceJaccard.mat","J")
toc


tic
[SimilarUsers] = similar_pairs(J,0.4,users,Nu)
toc