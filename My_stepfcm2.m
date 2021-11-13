function [U_new, center, obj_fcn,w_center] = My_stepfcm2(data, U, cluster_n, expo,y,landa)
% 
mf = U.^expo;       % MF matrix after exponential modification
center = mf*data./((ones(size(data, 2), 1)*sum(mf'))'); % new center
w_center = mf*y./((ones(size(y, 2), 1)*sum(mf'))'); 
[dist ,distW] = My_distfcm(center, data,w_center,y);       % fill the distance matrix
obj_fcn = sum(sum((dist.^2+((distW).^2)*landa).*mf));  % objective function
tmp = (dist.^2+(distW.^2)*landa).^(-1/(expo-1));      % calculate new U, suppose expo != 1
U_new = tmp./(ones(cluster_n, 1)*sum(tmp));
