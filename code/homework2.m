%%
%Loading Data
%test = importfile("implementation/dataset/vote.csv", [2, Inf]);
data = readtable('dataset/test.csv');
%%
T = data(:,1:end); %T is the Transaction_data
%Generate distinct items for itemset
items = T.Properties.VariableNames';
%%
%Get and Initialize minsupport
% prompt = 'Enter min_support: ';
% min_support = input(prompt);
min_support = 2;
%%
%Frequent itemsets generation
%----------------------------
frequent_itemsets = apriori_gen(min_support, items, T);  
%%
%Printing itemsets
disp('Frequent itemsets: ');
disp(frequent_itemsets(:,[1, 3:end]));





