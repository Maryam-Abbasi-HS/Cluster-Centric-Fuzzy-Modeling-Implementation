function [ error ] = test_Zero_Order( C_N,m,Testing,W,c )
samples=Testing(1:end,2:end);
% samples=samples(1:end,:);
y=Testing(:,1);
% y=y(1:end,:);
[h,center_n]=size(W);
% [TW, TUi, obj_fcn]=My_fcm(samples,C_N,y,2,0,m,R(:,238:end));
% cW=[c ,W];
TUi=CreatU(W,C_N,samples,m);
% TUi=transpose(TUi);
sigmaFL=TUi(1,:).^m;
Tfl_Rules=[];
for i=2:C_N
    sigmaFL=sigmaFL(1,:)+(TUi(i,:).^m);
end
for i=1:C_N
  Tfl_Rules=[Tfl_Rules;(TUi(i,:).^m)./sigmaFL(1,:)];
end
h=Tfl_Rules(1,:)*(c(1,1));
for i=2:C_N
h=h+(Tfl_Rules(i,:)*(c(i,1)));
end
[s2,s3]=size(h);
e=y-transpose(h);

p=(e.^2);
error=sum(p(:,1))/s3;

end

