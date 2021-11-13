function [ error ] = first_order( C_N,m,landa,P,Tranig,Testing,W,c)
% U = rand(cluster_n, data_n);


U=[];
data_n = size(Testing, 1);

 samples=Tranig(1:end,2:end);
% 
 y=Tranig(:,1);
 cW=[c,W];
Ui=CreatU(W,C_N,samples,m);
% Ui=transpose(Ui);
sigmaFL=Ui(1,:).^m;
fl_Rules=[];
for i=2:C_N
    sigmaFL=sigmaFL+(Ui(i,:).^m);
end
for i=1:C_N
    fl_Rules=[fl_Rules;Ui(i,:).^m./sigmaFL];
end
%%%%%%%%%%%%FireLevelRules%%%%%%%%%%%%%%%%%%%%%%%%%

[n1,m1]=size(fl_Rules);

%  Phi_Rule1=[];Phi_Rule2=[];
temp=[];PHI=[];
 for j=1:C_N
     Phi_Rules=[];
 for i=1:m1

      
 Phi_Rules=[Phi_Rules; (samples(i,1)-W(j,1))*fl_Rules(j,i)', (samples(i,2)-W(j,2))*fl_Rules(j,i)', (samples(i,3)-W(j,3))*fl_Rules(j,i)', (samples(i,4)-W(j,4))*fl_Rules(j,i)', (samples(i,5)-W(j,5))*fl_Rules(j,i)', (samples(i,6)-W(j,6))*fl_Rules(j,i)', (samples(i,7)-W(j,7))*fl_Rules(j,i)'];
 end
PHI=[PHI,Phi_Rules];
 end


% for i=1:C_N
% 
% end
h=fl_Rules(1,:)*c(1,1);
for i=2:C_N
h=h+fl_Rules(i,:)*c(i,1);


end
 coef=inv((transpose(PHI)*PHI))*transpose(PHI)*(y-transpose(h));
%  coef=PHI\(y-transpose(h));
% coefRule2=Phi_Rule2\y;


%%%%%%%*************************************%test*******************************

TU=[];
samples=Testing(1:end,2:end);
% samples=samples(1:end,:);
y=Testing(:,1);
% y=y(1:end,:);
[h,center_n]=size(W);
% [TW, TUi, obj_fcn]=My_fcm(samples,C_N,y,2,0,m,R(:,238:end));

TUi=CreatU(W,C_N,samples,m);
% TUi=transpose(TUi);
% Tc=TW(:,1);
% TW=TW(:,2:end);
%%%%%%%%%Rule1%%%%%%%%%%%%%%%%%%%%%%
sigmaFL=TUi(1,:).^m;
Tfl_Rules=[];
for i=2:C_N
    sigmaFL=sigmaFL+(TUi(i,:).^m);
end
for i=1:C_N
  Tfl_Rules=[Tfl_Rules;(TUi(i,:).^m)./sigmaFL];
end

 [n1,m1]=size(Tfl_Rules);

for i=1:m1   
        TPhi_Rules=[];TPHI=[];
 for j=1:C_N
 

 TPhi_Rules=[(samples(i,1)-W(j,1))*Tfl_Rules(j,i)', (samples(i,2)-W(j,2))*Tfl_Rules(j,i)', (samples(i,3)-W(j,3))*Tfl_Rules(j,i)', (samples(i,4)-W(j,4))*Tfl_Rules(j,i)', (samples(i,5)-W(j,5))*Tfl_Rules(j,i)', (samples(i,6)-W(j,6))*Tfl_Rules(j,i)', (samples(i,7)-W(j,7))*Tfl_Rules(j,i)'];
  TPHI=[TPHI,TPhi_Rules];
 end

  TPHI=transpose(TPHI);
F(i)=sum(coef.*(TPHI));
 end

h=Tfl_Rules(1,:)*c(1,1);
for i=2:C_N
h=h+(Tfl_Rules(i,:)*c(i,1));


end


F=F+(h);
%%%%%%%%%%%%%%%%%%%%%errror
[s2,s3]=size(F);
e=y-transpose(F);

p=(e.^2);
error=sum(p(:,1))/s3;



end

