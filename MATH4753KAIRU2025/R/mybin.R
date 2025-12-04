mybin=function(iter=100,n=10,p=.7){
  sam.mat = matrix(0,nr=n,nc=iter)
  succ=c()
  for(i in 1:iter){
    sam.mat[,i] = rbinom(n,1,p)
    succ[i] = sum(sam.mat[,i])
  }
  succ.tab = table(factor(succ,levels=0:n))
  barplot(succ.tab/iter, col=rainbow(n+1),
          main="BINOMIAL simulation")
  succ.tab/iter
}
