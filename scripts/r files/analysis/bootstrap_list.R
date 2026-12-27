library(boot)
set.seed(136)
su_stat <- function(combined_data, indices, n1) {

  idx1 <- indices[1:n1]
  idx2 <- indices[(n1 + 1):length(indices)]
  
  median(combined_data[idx1]) / median(combined_data[idx2])
}
#[1-,] para descartar a primeira execução, garantindo um resultado com menos anomalias...
ci_su <- function(data1, data2, R = 10000) {
  t1 <- data1[-1,]$Execution.Time..ms.
  t2 <- data2[-1,]$Execution.Time..ms.
  
  n1 <- length(t1)
  combined <- c(t1, t2)
  
  boot_res <- boot(
    data = combined, 
    statistic = su_stat, 
    R = R, 
    n1 = n1,
    strata = c(rep(1, n1), rep(2, length(t2))) 
  )
  
  ci <- boot.ci(boot_res, type = c("perc", "bca"))
  
  point_estimate <- median(t1) / median(t2)
  
  list(
    speedup = point_estimate,
    boot_object = boot_res,
    ci = ci
  )
}

ci_list_nonindex <- list(
"SF1_Q1" =  list(SF1_Q_1, SF1_Q1_denorm),
"SF1_Q3" =  list(SF1_Q_3, SF1_Q3_denorm),
"SF1_Q6" =  list(SF1_Q_6, SF1_Q6_denorm),
"SF1_Q10" =  list(SF1_Q_10, SF1_Q10_denorm),
"SF1_Q12" =  list(SF1_Q_12, SF1_Q12_denorm),
  
"SF2_Q1" =  list(SF2_Q_1, SF2_Q1_denorm),
"SF2_Q3" =  list(SF2_Q_3, SF2_Q3_denorm),
"SF2_Q6" =  list(SF2_Q_6, SF2_Q6_denorm),
"SF2_Q10" =  list(SF2_Q_10, SF2_Q10_denorm),
"SF2_Q12" =  list(SF2_Q_12, SF2_Q12_denorm),
  
"SF5_Q1" =  list(SF5_Q_1, SF5_Q1_denorm),
"SF5_Q3" =  list(SF5_Q_3, SF5_Q3_denorm),
"SF5_Q6" =  list(SF5_Q_6, SF5_Q6_denorm),
"SF5_Q10" =  list(SF5_Q_10, SF5_Q10_denorm),
"SF5_Q12" =  list(SF5_Q_12, SF5_Q12_denorm),
  
"SF10_Q1" =  list(SF10_Q_1, SF10_Q1_denorm),
"SF10_Q3" =  list(SF10_Q_3, SF10_Q3_denorm),
"SF10_Q6" =  list(SF10_Q_6, SF10_Q6_denorm),
"SF10_Q10" =  list(SF10_Q_10, SF10_Q10_denorm),
"SF10_Q12" =  list(SF10_Q_12, SF10_Q12_denorm)
)
ci_list_index <- list(
  "SF1_Q1_index" =  list(SF1_Q1_index, SF1_Q1_denorm_index),
  "SF1_Q3_index" =  list(SF1_Q3_index, SF1_Q3_denorm_index),
  "SF1_Q6_index" =list(SF1_Q6_index, SF1_Q6_denorm_index),
  "SF1_Q10_index" =list(SF1_Q10_index, SF1_Q10_denorm_index),
  "SF1_Q12_index" =list(SF1_Q12_index, SF1_Q12_denorm_index),
  
  "SF2_Q1_index"= list(SF2_Q1_index, SF2_Q1_denorm_index),
  "SF2_Q3_index"= list(SF2_Q3_index, SF2_Q3_denorm_index),
  "SF2_Q6_index"=list(SF2_Q6_index, SF2_Q6_denorm_index),
  "SF2_Q10_index"=list(SF2_Q10_index, SF2_Q10_denorm_index),
  "SF2_Q12_index"= list(SF2_Q12_index, SF2_Q12_denorm_index),
  
  "SF5_Q1_index"=list(SF5_Q1_index, SF5_Q1_denorm_index),
  "SF5_Q3_index"=list(SF5_Q3_index, SF5_Q3_denorm_index),
  "SF5_Q6_index"=list(SF5_Q6_index, SF5_Q6_denorm_index),
  "SF5_Q10_index"=list(SF5_Q10_index, SF5_Q10_denorm_index),
  "SF5_Q12_index"=list(SF5_Q12_index, SF5_Q12_denorm_index),
  
  "SF10_Q1_index"=list(SF10_Q1_index, SF10_Q1_denorm_index),
  "SF10_Q3_index"=list(SF10_Q3_index, SF10_Q3_denorm_index),
  "SF10_Q6_index"=list(SF10_Q6_index, SF10_Q6_denorm_index),
  "SF10_Q10_index"=list(SF10_Q10_index, SF10_Q10_denorm_index),
  "SF10_Q12_index"=list(SF10_Q12_index, SF10_Q12_denorm_index)
)

non_index_results <- lapply(ci_list_nonindex, function(pair) {
  ci_su(pair[[1]], pair[[2]], R=10000)
})

index_results <- lapply(ci_list_index, function(pair) {
  ci_su(pair[[1]], pair[[2]],R=10000)
})
cat("Resultados Não Indexados\n")
for (q_name in names(non_index_results)) {
  cat("\nQuery:", q_name, "\n")
  
  res <- non_index_results[[q_name]]
  
  print(res$speedup)
  print(res$ci)
  print(res$boot_object$seed)
}

cat("\n Resultados Bootstrap Indexados\n")
for (q_name in names(index_results)) {
  cat("\nQuery:", q_name, "\n")
  
  res <- index_results[[q_name]]
  
  print(res$speedup)
  print(res$ci)
  print(res$boot_object$seed)
  
}

