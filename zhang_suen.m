function BW_Thinned = zhang_suen(BW_Original)

BW_Original = logical(BW_Original);
[rows, columns] = size(BW_Original);
BW_Thinned = BW_Original;
BW_Del = true(rows, columns);

changing = true;
while changing
    changing = false;

    % Step 1
    for i=2:rows-1
        for j=2:columns-1
            P = [BW_Thinned(i,j) ...
                 BW_Thinned(i-1,j) BW_Thinned(i-1,j+1) ...
                 BW_Thinned(i,j+1) BW_Thinned(i+1,j+1) ...
                 BW_Thinned(i+1,j) BW_Thinned(i+1,j-1) ...
                 BW_Thinned(i,j-1) BW_Thinned(i-1,j-1) ...
                 BW_Thinned(i-1,j)];

            if BW_Thinned(i,j)==1 && ...
               sum(P(2:end-1))>=2 && sum(P(2:end-1))<=6 && ...
               P(2)*P(4)*P(6)==0 && ...
               P(4)*P(6)*P(8)==0

                A = 0;
                for k=2:9
                    if P(k)==0 && P(k+1)==1
                        A = A+1;
                    end
                end

                if A==1
                    BW_Del(i,j)=false;
                    changing=true;
                end
            end
        end
    end
    BW_Thinned = BW_Thinned & BW_Del;

    % Step 2
    BW_Del = true(rows, columns);

    for i=2:rows-1
        for j=2:columns-1
            P = [BW_Thinned(i,j) ...
                 BW_Thinned(i-1,j) BW_Thinned(i-1,j+1) ...
                 BW_Thinned(i,j+1) BW_Thinned(i+1,j+1) ...
                 BW_Thinned(i+1,j) BW_Thinned(i+1,j-1) ...
                 BW_Thinned(i,j-1) BW_Thinned(i-1,j-1) ...
                 BW_Thinned(i-1,j)];

            if BW_Thinned(i,j)==1 && ...
               sum(P(2:end-1))>=2 && sum(P(2:end-1))<=6 && ...
               P(2)*P(4)*P(8)==0 && ...
               P(2)*P(6)*P(8)==0

                A = 0;
                for k=2:9
                    if P(k)==0 && P(k+1)==1
                        A = A+1;
                    end
                end

                if A==1
                    BW_Del(i,j)=false;
                    changing=true;
                end
            end
        end
    end
    BW_Thinned = BW_Thinned & BW_Del;
end