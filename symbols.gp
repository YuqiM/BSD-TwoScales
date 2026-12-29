models = [[0,-1,1,-7820,-263580],[0,0,1,-1,0],[0,1,1,-2,0]];
{
for(i=1,#models,
  E=ellinit(models[i]);
  [M,x]=msfromell(E,1);
  if(x==0,error("missing eigensymbol"));
  print(ellglobalred(E)[1]," ",ellrootno(E)," ",mseval(M,x,[0,oo]))
);
}
