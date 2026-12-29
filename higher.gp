{
for(i=1,2,
 E=ellinit([[0,0,1,-7,6],[1,-1,0,-79,289]][i]);
 N=ellglobalred(E)[1];
 print(N," ",ellrootno(E)," ",ellan(E,if(i==1,1300,9000)))
);
}
