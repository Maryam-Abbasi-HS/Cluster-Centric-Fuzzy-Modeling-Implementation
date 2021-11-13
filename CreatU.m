function [ V] = CreatU( center,cluster_n,data,expo )
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here

[dist] = distfcm(center, data);       % fill the distance matrix
  % objective function
tmp = dist.^(-2/(expo-1));  
t=(ones(cluster_n, 1)*sum(tmp));
U_new = tmp./t;
V=U_new;
end

