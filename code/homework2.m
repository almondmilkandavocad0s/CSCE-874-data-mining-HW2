
%%
%Loading Data
%test = importfile("implementation/dataset/vote.csv", [2, Inf]);
data = readtable('dataset/vote.csv');

%%
T = data(:,1:end); %T is the test_data input 
items = T.Properties.VariableNames';
%%
%Initializations
% prompt = 'Enter min_support: ';
% min_support = input(prompt);
min_support = 239;
%generating 1-itemset
f_k = [];
f_k_all = [];
c_k = [];
c_k_all = [];
k = 1;

%C_1
%C_1 = {};
len = length(items);
c_itemset = [];
keys = cell(len,1);
itemset = strings(len,1);
c_support_count = [];
for k = 1 : len
    keys(k) = items(k);
    itemset(k) = strjoin(keys(k),', ');
    %c_support_count(k) = length(find(T.(items{k}) == 'y'));
    c_support_count(k) = length(find(strcmp(T.(items{k}), 'y')));
end
iteration = ones(length(items), 1);
c_k = table(iteration, keys, itemset, c_support_count');
c_k.Properties.VariableNames = {'iteration', 'keys', 'itemset','support_count'};
c_k_all = [c_k_all; c_k];
%%
%F1
f_k = c_k(c_k.support_count>min_support,:);
f_k_all = [f_k_all; f_k];

%%
k = 2;
while (height(f_k)>0)
    %C_k: Generating candidate n-itemsets
    
    if iscell(f_k.keys{1})
        f_k.keys{:};
        unqKeys = unique(vertcat(f_k.keys{:}));
    else
        f_k.keys(:);
        unqKeys = unique(vertcat(f_k.keys(:)));
    end
    nFreqSet = nchoosek(unqKeys,k);
    [len, ~] = size(nFreqSet);
    support_count = zeros(len,1);
    itemset = strings(len,1);
    keys = cell(len,1);
    for j = 1 : len
        freqSet = nFreqSet(j,:);
        keys(j) = {freqSet};
        itemset(j) = strjoin(freqSet,', ');
        query = ones(1, length(freqSet));
        %t2Logical = T{:,freqSet} == 'y';
        t2Logical = strcmp(T{:,freqSet}, 'y');
        T2 = T(ismember(t2Logical, query, 'rows'),:);
        support_count(j) =  height(T2);
    end  
    iteration = zeros(len, 1);
    iteration(:) = k;
    c_k = table(iteration, keys, itemset, support_count);
    c_k_all = [c_k_all; c_k]; %all candidates
    %F_k: Prune and generate frequent n-itemsets
    %Prunning
    f_k = c_k(c_k.support_count > min_support,:);
    f_k_all = [f_k_all; f_k];
    k = k+1;
end

frequent_itemsets = f_k_all.itemset;
disp('Frequent itemsets: ');
disp(frequent_itemsets);












