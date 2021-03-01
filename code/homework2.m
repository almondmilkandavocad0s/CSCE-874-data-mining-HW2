%%
%Loading Data
%test = dimportfile("implementation/dataset/vote.csv", [2, Inf]);
data = readtable('dataset/test.csv');
%%
T = data(:,1:end); %T is the Transaction_data
%Generate distinct items for itemset
items = T.Properties.VariableNames';
%%
%Get and Initialize minsupport
prompt = 'Enter min_support: ';
min_support = input(prompt);
%min_support = 2;
value = 'y';
%%
%Frequent itemsets generation
%----------------------------
frequent_itemsets = apriori(min_support, items, T, value);  
%%
%Printing itemsets
disp('Frequent itemsets: ');
disp(frequent_itemsets(:,[1, 3:end]));
%%
%Rules Generation
%----------------
%generate rule combos 
prompt = 'Enter min_confidence: ';
min_confidence = input(prompt);
%min_confidence = 0.5;
rules = ap_genrules(frequent_itemsets, min_confidence);
disp(sortrows(rules));




