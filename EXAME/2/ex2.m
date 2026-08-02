x = load('input.mat');
names = x.list;
namount = length(names);
disp(namount);
aamount = 0;
for i=1:namount
    testname = x.list{i}; 
    if strcmp(testname, 'Adão') 
        aamount = aamount + 1;
    end
end
disp(aamount);
m = 500; 
k = 4;
aFilter = 0;
hashes = kHashValues('Adão', k);
for j = 1:k
    index = mod(hashes(j), m) + 1;
    numNames = 938;
    chaves = key_gen(m);
    exists_name = zeros(1, numNames);
    for i = 1:numNames
        exists_name(i) = isMember(vetor, U1{i}, 1);

        if exists_word(i)
            aFilter = aFilter + 1;
        end

    end
end
disp(aFilter);