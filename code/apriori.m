function [f_k_all] = apriori(min_support,items, T, value)
%APRIORI_GEN Summary of this function goes here
%   Detailed explanation goes here
%generating 1-itemset
f_k = [];
f_k_all = [];
c_k = [];
k = 1;
len = length(items);
c_itemset = [];
keys = cell(len,1);
itemset = strings(len,1);
c_support_count = [];
for i = 1 : len
    keys(i) = items(i);
    itemset(i) = strjoin(keys(i),', ');
    c_support_count(i) = length(find(strcmp(T.(items{i}), value)));
end
iteration = ones(length(items), 1);
c_k = table(iteration, keys, itemset, c_support_count');
c_k.Properties.VariableNames = {'iteration', 'keys', 'itemset','support_count'};
%%
%F1
f_k = c_k(c_k.support_count>=min_support,:);
f_k_all = [f_k_all; f_k];

%%
k = k+1;
while (height(f_k)>0)
    %C_k: Generating candidate n-itemsets
    
    if iscell(f_k.keys{1})
        f_k.keys{:};
        unqKeys = unique(vertcat(f_k.keys{:}))
    else
        f_k.keys(:);
        unqKeys = unique(vertcat(f_k.keys(:)))
    end
    f_k = apriori_gen(unqKeys, k, T, value, min_support); 
    f_k_all = [f_k_all; f_k];
    k = k+1;
end
end

