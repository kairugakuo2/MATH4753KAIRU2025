mysample=function(n=1000, iter=30, time=1){
  means=rep(0, iter)
  for(i in 1:iter){
    samp = sample(1:n, n, replace=TRUE)
    means[i] = mean(samp)
  }
  hist(means, main=paste("Iteration", time),
       col="lightblue")
  invisible(means)
}
