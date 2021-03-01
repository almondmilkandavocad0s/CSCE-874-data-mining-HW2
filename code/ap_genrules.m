function [rulesPruned] = ap_genrules(fk, min_confidence)
%AP_GENRULES Summary of this function goes here
%   Detailed explanation goes here
%%
%% 
%kin = 2;
fk2 = fk;
fk2.Properties.RowNames = fk2.itemset;
%%
kin = max(fk.iteration)-1;
highFreqItems = fk(fk.iteration == max(fk.iteration),:);
rulesPruned = [];
for h = 1 : height(highFreqItems)
    hm = highFreqItems(h, :);
    keys = hm.keys{1};
    supp_count_aUb = hm.support_count;
    j = 1;
    for k = kin : -1 : 1
        rule_l = nchoosek(keys, k);
        for i = 1:height(rule_l)
            b = rule_l(i,:);
            rule_left{j,:} = strjoin(sort(b),', ');
            rr = sort(setdiff(keys, b));
            rule_right{j,:} = strjoin(rr,', ');

            % Confidence(A->B)=Support_count(A∪B)/Support_count(A)
            bkey = strjoin(sort(b),', ');
            supp_count_a = fk2(bkey,:).support_count;
            confidence(j,:) = supp_count_aUb/supp_count_a;
            j = j + 1;
        end    
    end
    rules = table(rule_left,rule_right, confidence);
    rules.Properties.VariableNames = {'left', 'right', 'confidence'};
    rulesPruned = [rulesPruned; rules(rules.confidence >= min_confidence, :)];
end
