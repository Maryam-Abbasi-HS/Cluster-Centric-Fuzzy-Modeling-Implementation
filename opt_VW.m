function[ center, w_center] = opt_VW( center,Tranig, w_center,landa,expo,cluster_n)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
data=Tranig(1:end,2:end);
% samples=samples(1:end,:);
y=Tranig(:,1);
[dist ,distW] = My_distfcm(center, data,w_center,y);       % fill the distance matrix  % objective function
tmp = (dist.^2+(distW.^2)*landa);      % calculate new U, suppose expo != 1
U = (tmp./(ones(cluster_n, 1)*sum(tmp))).^(-1/(expo-1));

mf = U.^expo;       % MF matrix after exponential modification
center = mf*data./((ones(size(data, 2), 1)*sum(mf'))'); % new center
w_center = mf*y./((ones(size(y, 2), 1)*sum(mf'))');
end

