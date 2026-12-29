models = [[0,0,1,-7,6],[1,-1,0,-79,289]];
points = [[[-3,0],[-1,3],[11,35]],[[-10,7],[-9,19],[-8,23],[0,17]]];
testprimes = [[5,11,17],[5,11,23,73]];
{
for(i=1,2,
  E=ellinit(models[i]); P=points[i]; n=#P;
  for(j=1,n,if(!ellisoncurve(E,P[j]),error("invalid point")));
  if(E.disc%3==0 || ellcard(ellinit(E,3))!=7,error("torsion test"));
  A=matrix(n,n);
  for(j=1,n,
    p=testprimes[i][j]; if(E.disc%p==0,error("bad prime"));
    F=ellinit(E,p); m=ellcard(F);
    if(m%4!=2,error("wrong group order"));
    A[j,]=vector(n,l,ellmul(F,P[l],m/2)!=[0]);
    print("p=",p," size=",m," bits=",A[j,])
  );
  if(matdet(A)%2!=1,error("dependent reductions"));
  print("independent points: ",n)
);
}
