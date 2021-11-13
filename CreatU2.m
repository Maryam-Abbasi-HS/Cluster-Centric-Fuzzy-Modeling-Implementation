function [ U] = CreatU2( center,cluster_n,data,m )
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here


        for i = 1:size(data,1)
            for h = 1:cluster_n
                acc = 0;
                for j = 1:cluster_n
                   val = (norm(data(i,:) - center(h,:))/norm(data(i,:) - center(j,:))).^(2/(m-1));
                   acc = acc + val;
                   val = 0;
                end
                U(i,h) = 1 ./ acc;
            end
        end
end

