% % % % Data = readtable('data.mat');
% % % Data=Data{:,:};
Data= load('data.mat', 'dataset');
Data=Data.dataset;
data_n = size(Data, 1);
P=0.6;

idx=randperm(data_n);
Tranig=Data(idx(1:round(P*data_n+1)),:);
Testing=Data(idx(round(P*data_n):end),:);
if P==1
Testing=Tranig;
end
% 

optmL=[];

k=1;
t=1;
Ws=[];
for c=2:7
    error=0;
errors=[];M=[];Landas=[];
 [ W,cy ] = Zero_order( c,2,1.2,Tranig );
   r= test_Zero_Order( c,2,Tranig,W,cy );
%    error=error+r;
%   M=[M 1.1];
%           Landas=[Landas 1];
%          
%           errors=[errors error] ;
ww{k}=W;
cc{k}=cy;
k=k+1;
 for m=1.2:0.1:5
  for L=1.2:0.1:100
 
  
          error=0;
        %  for i=1 :40
         [ W,cy ] = opt_VW( W,Tranig, cy,L,m,c);
            error= test_Zero_Order( c,m,Tranig,W,cy );
           
          
        %  end
ww{k}=W;
cc{k}=cy;
k=k+1;
          M=[M m];
          Landas=[Landas L];
%           error=error/40;
          errors=[errors error] ;
      end
   
  end
     [opt,indx]=min(errors);
      optmL=[optmL;Landas(indx),M(indx),errors(indx)];
optc{t}=cc(indx);
optw{t}=ww(indx);
t=t+1;
ww={};
cc={};
k=1;
end
optmL
er=[];
%  er=0;
%   for i=1:40
% 
% [ W,cy ] = opt_VW(cell2mat(optw{1,1}(1)),Tranig, cell2mat(optc{1,1}(1)),(optmL(1,1)),(optmL(1,2)),5);
% zeroEr= test_Zero_Order(5,(optmL(1,2)),Tranig, cell2mat(optw{1,1}(1)), cell2mat(optc{1,1}(1)) );
% 

er=first_order(6,(optmL(5,2)),(optmL(5,1)),1,Tranig,Tranig, cell2mat(optw{1,5}(1)),cell2mat(optc{1,5}(1)));
%  end
  er