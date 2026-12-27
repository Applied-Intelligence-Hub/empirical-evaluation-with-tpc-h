#Norm 

SF1_Q_1 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q1", stringsAsFactors=TRUE)
SF1_Q_3 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q3", stringsAsFactors=TRUE)
SF1_Q_6 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q6", stringsAsFactors=TRUE)
SF1_Q_10 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF1 - Q10", stringsAsFactors=TRUE)
SF1_Q_12 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF1 - Q12", stringsAsFactors=TRUE)

SF2_Q_1 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q1", stringsAsFactors=TRUE)
SF2_Q_3 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q3", stringsAsFactors=TRUE)
SF2_Q_6 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q6", stringsAsFactors=TRUE)
SF2_Q_10 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF2 - Q10", stringsAsFactors=TRUE)
SF2_Q_12 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF2 - Q12", stringsAsFactors=TRUE)

SF5_Q_1 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q1", stringsAsFactors=TRUE)
SF5_Q_3 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q3", stringsAsFactors=TRUE)
SF5_Q_6 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q6", stringsAsFactors=TRUE)
SF5_Q_10 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF5 - Q10", stringsAsFactors=TRUE)
SF5_Q_12 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF5 - Q12", stringsAsFactors=TRUE)

SF10_Q_1 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q1", stringsAsFactors=TRUE)
SF10_Q_3 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q3", stringsAsFactors=TRUE)
SF10_Q_6 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q6", stringsAsFactors=TRUE)
SF10_Q_10 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                         header=TRUE, na="", sheet="SF10 - Q10", stringsAsFactors=TRUE)
SF10_Q_12 <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                         header=TRUE, na="", sheet="SF10 - Q12", stringsAsFactors=TRUE)


#Norm Index

SF1_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q1 Index", stringsAsFactors=TRUE)
SF1_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q3 Index", stringsAsFactors=TRUE)
SF1_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF1 - Q6 Index", stringsAsFactors=TRUE)
SF1_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF1 - Q10 Index", stringsAsFactors=TRUE)
SF1_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF1 - Q12 Index", stringsAsFactors=TRUE)

SF2_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q1 Index", stringsAsFactors=TRUE)
SF2_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q3 Index", stringsAsFactors=TRUE)
SF2_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF2 - Q6 Index", stringsAsFactors=TRUE)
SF2_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF2 - Q10 Index", stringsAsFactors=TRUE)
SF2_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF2 - Q12 Index", stringsAsFactors=TRUE)

SF5_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q1 Index", stringsAsFactors=TRUE)
SF5_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q3 Index", stringsAsFactors=TRUE)
SF5_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                       header=TRUE, na="", sheet="SF5 - Q6 Index", stringsAsFactors=TRUE)
SF5_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF5 - Q10 Index", stringsAsFactors=TRUE)
SF5_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF5 - Q12 Index", stringsAsFactors=TRUE)

SF10_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q1 Index", stringsAsFactors=TRUE)
SF10_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q3 Index", stringsAsFactors=TRUE)
SF10_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                        header=TRUE, na="", sheet="SF10 - Q6 Index", stringsAsFactors=TRUE)
SF10_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                         header=TRUE, na="", sheet="SF10 - Q10 Index", stringsAsFactors=TRUE)
SF10_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                         header=TRUE, na="", sheet="SF10 - Q12 Index", stringsAsFactors=TRUE)

#Norm Index

SF1_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q1 Index", stringsAsFactors=TRUE)
SF1_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q3 Index", stringsAsFactors=TRUE)
SF1_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q6 Index", stringsAsFactors=TRUE)
SF1_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q10 Index", stringsAsFactors=TRUE)
SF1_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q12 Index", stringsAsFactors=TRUE)

SF2_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q1 Index", stringsAsFactors=TRUE)
SF2_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q3 Index", stringsAsFactors=TRUE)
SF2_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q6 Index", stringsAsFactors=TRUE)
SF2_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q10 Index", stringsAsFactors=TRUE)
SF2_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q12 Index", stringsAsFactors=TRUE)

SF5_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q1 Index", stringsAsFactors=TRUE)
SF5_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q3 Index", stringsAsFactors=TRUE)
SF5_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q6 Index", stringsAsFactors=TRUE)
SF5_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q10 Index", stringsAsFactors=TRUE)
SF5_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q12 Index", stringsAsFactors=TRUE)

SF10_Q1_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q1 Index", stringsAsFactors=TRUE)
SF10_Q3_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q3 Index", stringsAsFactors=TRUE)
SF10_Q6_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q6 Index", stringsAsFactors=TRUE)
SF10_Q10_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                                header=TRUE, na="", sheet="SF10 - Q10 Index", stringsAsFactors=TRUE)
SF10_Q12_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                                header=TRUE, na="", sheet="SF10 - Q12 Index", stringsAsFactors=TRUE)


#Denorm
SF1_Q1_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q1 Denorm", stringsAsFactors=TRUE)
SF1_Q3_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q3 Denorm", stringsAsFactors=TRUE)
SF1_Q6_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q6 Denorm", stringsAsFactors=TRUE)
SF1_Q10_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q10 Denorm", stringsAsFactors=TRUE)
SF1_Q12_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q12 Denorm", stringsAsFactors=TRUE)

SF2_Q1_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q1 Denorm", stringsAsFactors=TRUE)
SF2_Q3_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q3 Denorm", stringsAsFactors=TRUE)
SF2_Q6_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q6 Denorm", stringsAsFactors=TRUE)
SF2_Q10_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q10 Denorm", stringsAsFactors=TRUE)
SF2_Q12_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q12 Denorm", stringsAsFactors=TRUE)

SF5_Q1_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q1 Denorm", stringsAsFactors=TRUE)
SF5_Q3_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q3 Denorm", stringsAsFactors=TRUE)
SF5_Q6_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q6 Denorm", stringsAsFactors=TRUE)
SF5_Q10_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q10 Denorm", stringsAsFactors=TRUE)
SF5_Q12_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q12 Denorm", stringsAsFactors=TRUE)

SF10_Q1_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q1 Denorm", stringsAsFactors=TRUE)
SF10_Q3_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q3 Denorm", stringsAsFactors=TRUE)
SF10_Q6_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q6 Denorm", stringsAsFactors=TRUE)
SF10_Q10_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                                header=TRUE, na="", sheet="SF10 - Q10 Denorm", stringsAsFactors=TRUE)
SF10_Q12_denorm <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                                header=TRUE, na="", sheet="SF10 - Q12 Denorm", stringsAsFactors=TRUE)

#Denorm Index
SF1_Q1_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q1 Denorm Index", stringsAsFactors=TRUE)
SF1_Q3_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q3 Denorm Index", stringsAsFactors=TRUE)
SF1_Q6_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF1 - Q6 Denorm Index", stringsAsFactors=TRUE)
SF1_Q10_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q10 Denorm Index", stringsAsFactors=TRUE)
SF1_Q12_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF1 - Q12 Denorm Index", stringsAsFactors=TRUE)

SF2_Q1_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q1 Denorm Index", stringsAsFactors=TRUE)
SF2_Q3_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q3 Denorm Index", stringsAsFactors=TRUE)
SF2_Q6_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF2 - Q6 Denorm Index", stringsAsFactors=TRUE)
SF2_Q10_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q10 Denorm Index", stringsAsFactors=TRUE)
SF2_Q12_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF2 - Q12 Denorm Index", stringsAsFactors=TRUE)

SF5_Q1_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q1 Denorm Index", stringsAsFactors=TRUE)
SF5_Q3_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q3 Denorm Index", stringsAsFactors=TRUE)
SF5_Q6_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF5 - Q6 Denorm Index", stringsAsFactors=TRUE)
SF5_Q10_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q10 Denorm Index", stringsAsFactors=TRUE)
SF5_Q12_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF5 - Q12 Denorm Index", stringsAsFactors=TRUE)

SF10_Q1_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF10 - Q1 Denorm Index", stringsAsFactors=TRUE)
SF10_Q3_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF10 - Q3 Denorm Index", stringsAsFactors=TRUE)
SF10_Q6_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                              header=TRUE, na="", sheet="SF10 - Q6 Denorm Index", stringsAsFactors=TRUE)
SF10_Q10_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q10 Denorm Index", stringsAsFactors=TRUE)
SF10_Q12_denorm_index <- readXL("../../../results/Queries_Comparação.xlsx", rownames=FALSE, 
                               header=TRUE, na="", sheet="SF10 - Q12 Denorm Index", stringsAsFactors=TRUE)


summarized_row <- function(query, label) {
  queriesSample <- query[-1, ]$Execution.Time..ms.
  queries_IO <- query[-1,]
  data.frame(
    dataset = label,
    mean_ms = mean(queriesSample, na.rm = TRUE),
    sd_ms = sd(queriesSample, na.rm = TRUE),
    median_ms = median(queriesSample, na.rm = TRUE),
    iqr_ms = IQR(queriesSample, na.rm = FALSE),
    shared_peak_mem = median(queries_IO$Peak.Memory..KB.),
    shared_hit_blks = median(queries_IO$Shared.Hit.Blocks),
    shared_read_blks = median(queries_IO$Shared.Read.Blocks),
    shared_temp_blks = median(queries_IO$Temp.Write.Blocks),
    stringsAsFactors = FALSE
  )
}


datasets <- list(
  # Norm
  SF1_Q1 = SF1_Q_1, SF1_Q3 = SF1_Q_3, SF1_Q6 = SF1_Q_6, SF1_Q10 = SF1_Q_10, SF1_Q12 = SF1_Q_12,
  SF2_Q1 = SF2_Q_1, SF2_Q3 = SF2_Q_3, SF2_Q6 = SF2_Q_6, SF2_Q10 = SF2_Q_10, SF2_Q12 = SF2_Q_12,
  SF5_Q1 = SF5_Q_1, SF5_Q3 = SF5_Q_3, SF5_Q6 = SF5_Q_6, SF5_Q10 = SF5_Q_10, SF5_Q12 = SF5_Q_12,
  SF10_Q1 = SF10_Q_1, SF10_Q3 = SF10_Q_3, SF10_Q6 = SF10_Q_6, SF10_Q10 = SF10_Q_10, SF10_Q12 = SF10_Q_12,
  # Norm Index
  SF1_Q1_index = SF1_Q1_index, SF1_Q3_index = SF1_Q3_index, SF1_Q6_index = SF1_Q6_index, SF1_Q10_index = SF1_Q10_index, SF1_Q12_index = SF1_Q12_index,
  SF2_Q1_index = SF2_Q1_index, SF2_Q3_index = SF2_Q3_index, SF2_Q6_index = SF2_Q6_index, SF2_Q10_index = SF2_Q10_index, SF2_Q12_index = SF2_Q12_index,
  SF5_Q1_index = SF5_Q1_index, SF5_Q3_index = SF5_Q3_index, SF5_Q6_index = SF5_Q6_index, SF5_Q10_index = SF5_Q10_index, SF5_Q12_index = SF5_Q12_index,
  SF10_Q1_index = SF10_Q1_index, SF10_Q3_index = SF10_Q3_index, SF10_Q6_index = SF10_Q6_index, SF10_Q10_index = SF10_Q10_index, SF10_Q12_index = SF10_Q12_index,
  # Denorm
  SF1_Q1_denorm = SF1_Q1_denorm, SF1_Q3_denorm = SF1_Q3_denorm, SF1_Q6_denorm = SF1_Q6_denorm, SF1_Q10_denorm = SF1_Q10_denorm, SF1_Q12_denorm = SF1_Q12_denorm,
  SF2_Q1_denorm = SF2_Q1_denorm, SF2_Q3_denorm = SF2_Q3_denorm, SF2_Q6_denorm = SF2_Q6_denorm, SF2_Q10_denorm = SF2_Q10_denorm, SF2_Q12_denorm = SF2_Q12_denorm,
  SF5_Q1_denorm = SF5_Q1_denorm, SF5_Q3_denorm = SF5_Q3_denorm, SF5_Q6_denorm = SF5_Q6_denorm, SF5_Q10_denorm = SF5_Q10_denorm, SF5_Q12_denorm = SF5_Q12_denorm,
  SF10_Q1_denorm = SF10_Q1_denorm, SF10_Q3_denorm = SF10_Q3_denorm, SF10_Q6_denorm = SF10_Q6_denorm, SF10_Q10_denorm = SF10_Q10_denorm, SF10_Q12_denorm = SF10_Q12_denorm,
  # Denorm Index
  SF1_Q1_denorm_index = SF1_Q1_denorm_index, SF1_Q3_denorm_index = SF1_Q3_denorm_index, SF1_Q6_denorm_index = SF1_Q6_denorm_index, SF1_Q10_denorm_index = SF1_Q10_denorm_index, SF1_Q12_denorm_index = SF1_Q12_denorm_index,
  SF2_Q1_denorm_index = SF2_Q1_denorm_index, SF2_Q3_denorm_index = SF2_Q3_denorm_index, SF2_Q6_denorm_index = SF2_Q6_denorm_index, SF2_Q10_denorm_index = SF2_Q10_denorm_index, SF2_Q12_denorm_index = SF2_Q12_denorm_index,
  SF5_Q1_denorm_index = SF5_Q1_denorm_index, SF5_Q3_denorm_index = SF5_Q3_denorm_index, SF5_Q6_denorm_index = SF5_Q6_denorm_index, SF5_Q10_denorm_index = SF5_Q10_denorm_index, SF5_Q12_denorm_index = SF5_Q12_denorm_index,
  SF10_Q1_denorm_index = SF10_Q1_denorm_index, SF10_Q3_denorm_index = SF10_Q3_denorm_index, SF10_Q6_denorm_index = SF10_Q6_denorm_index, SF10_Q10_denorm_index = SF10_Q10_denorm_index, SF10_Q12_denorm_index = SF10_Q12_denorm_index
)


summary_df <- do.call(
  rbind,
  lapply(names(datasets), function(nm) summarized_row(datasets[[nm]], nm))
)
write.csv(summary_df, "../../../results/Resumo_Queries.csv", row.names = FALSE)
