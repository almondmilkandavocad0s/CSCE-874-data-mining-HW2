function rules = ruleGeneration(x, min_conf)
    rules = [];
    for j = 1 : size(x, 1)
        sTemp = strsplit(x.itemset(j), ', ');
            if strcmp(sTemp(1), x.itemset(j)) == 0
                if size(sTemp, 2) > 2
                    Isupport_count = x.support_count(j);
                    for i = 1 : size(sTemp, 2)
                    end
                else 
                    Isupport_count = x.support_count(j);
                    for i = 1 : size(sTemp, 2)
                        for m = 1 : size(x, 1)
                            if strcmp(x.itemset(m), sTemp(i)) == 1
                                conf = Isupport_count / x.support_count(m);
                                if conf >= min_conf
                                    if i == 1
                                        temp = [sTemp(i) ' -> ' sTemp(i + 1) ' : conf = ' conf];
                                        tempStr = join(temp);
                                        rules = [rules, tempStr];
                                    else
                                        temp = [sTemp(i) ' -> ' sTemp(i - 1) ' : conf = ' conf];
                                        tempStr = join(temp);
                                        rules = [rules, tempStr];
                                    end
                                end
                            end
                        end
                    end
                end 
            end
     end
end
