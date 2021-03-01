function [f_k] = apriori_gen(items,k, T, value, min_support)
%APRIORI_GEN 
%   Candidate generation
nFreqSet = nchoosek(items,k);

%Candidate Prunning
[len, ~] = size(nFreqSet);
support_count = zeros(len,1);
itemset = strings(len,1);
keys = cell(len,1);
for j = 1 : len
    freqSet = nFreqSet(j,:);
    keys(j) = {freqSet};
    itemset(j) = strjoin(freqSet,', ');
    query = ones(1, length(freqSet));
    t2Logical = strcmp(T{:,freqSet}, value);
    T2 = T(ismember(t2Logical, query, 'rows'),:);
    support_count(j) =  height(T2);
end  
iteration = zeros(len, 1);
iteration(:) = k;
c_k = table(iteration, keys, itemset, support_count);
%F_k: Prune and generate frequent n-itemsets
f_k = c_k(c_k.support_count >= min_support,:);
end

