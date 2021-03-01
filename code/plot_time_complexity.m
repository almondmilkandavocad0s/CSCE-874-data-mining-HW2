%%
%Submitted By: Jyotsna Ramanan
%NUID: 76830614
%Loading Data
%test = dimportfile("implementation/dataset/vote.csv", [2, Inf]);
data = readtable('dataset/vote.csv');
%%
T = data(:,1:end); %T is the Transaction_data
%Generate distinct items for itemset
items = T.Properties.VariableNames';
%%
%Get and Initialize minsupport
%prompt = 'Please enter minimum support count(Ex: 3, 90, 250, etc,): ';
%min_support = input(prompt);
%min_support = 2;
min_support_array = [];
elapsed_time = [];
rules_count = [];
value = 'y';
min_confidence = 0.9;
%%
%Frequent itemsets generation
%----------------------------
for i = 10:20:235
    min_support = i;
    tic
    frequent_itemsets = apriori(min_support, items, T, value);
    
%Rules Generation
%----------------
    rules = ap_genrules(frequent_itemsets, min_confidence);
    toc
    elapsed_time(i,1) = toc;
    elapse_time_100 = elapsed_time*100
    min_support_array(i,1) = min_support;
    rules_count(i,1) = height(rules)
end
%%
%array_cleaning
elapsed_time_cleaned = elapsed_time(any(elapsed_time,2),:);
min_supp_array_cleaned = min_support_array(any(min_support_array,2),:);
rules_count_cleaned = rules_count(any(rules_count,2),:);

%%
% figure
% support_time_plot = plot(min_support_array, elapse_time_100, 'Color', 'b', 'LineWidth',2, 'Marker', 'o', 'MarkerSize',10);
% title('Plot of Minimum Support vs Elapsed Time')
% xlabel('Minimum Support')
% ylabel('Elapsed Time')
%%
figure
support_time_plot = plot(min_supp_array_cleaned, elapsed_time_cleaned, 'Color', 'b', 'LineWidth',2, 'Marker', 'o', 'MarkerSize',10);
title('Plot of Minimum Support vs Elapsed Time')
xlabel('Minimum Support')
ylabel('Elapsed Time')
%%
figure
support_rules_plot = plot(min_supp_array_cleaned, rules_count_cleaned, 'Color', 'm', 'LineWidth',2, 'Marker', 'o', 'MarkerSize',10);
title('Plot of Minimum Support vs #Rules Generated')
xlabel('Minimum Support')
ylabel('# Rules Generated')