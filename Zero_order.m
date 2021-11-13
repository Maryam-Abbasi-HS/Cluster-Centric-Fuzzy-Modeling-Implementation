function [ W,c ] = Zero_order( C_N,m,landa,Tranig )



samples=Tranig(1:end,2:end);
y=Tranig(:,1);
% metric = @neweuclidean;Max = 1000;
% tol = 1e-3;
% Max = 1000;
% tol = 1e-5;
% v = repmat(max(samples), C_N, 1).*rand([C_N, 7]);
% [Ui,W,c]=newfcm2(samples,C_N,m,Max,tol,v,y,landa);
[W,Ui,f,c]=My_fcm2( samples, C_N,y, 2,landa,m);


end

