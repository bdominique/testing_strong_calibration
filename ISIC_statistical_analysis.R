library(pROC)
library(readr)
library(caret)



#ISIC 2020 DATASETS
ADAE_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Entire Dataset_calib.csv")
ADAE_Men_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Men_calib.csv")
ADAE_Men_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Men_Over_50_calib.csv")
ADAE_Men_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Men_Under_50_calib.csv")
ADAE_Women_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Women_calib.csv")
ADAE_Women_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Women_Over_50_calib.csv")
ADAE_Women_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Women_Under_50_calib.csv")
ADAE_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Age_under_50_calib.csv")
ADAE_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/1st Place/Age_over_50_calib.csv")

X2nd_Place_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Entire Dataset_calib.csv")
X2nd_Place_Men_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Men_calib.csv")
X2nd_Place_Men_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Men_Under_50_calib.csv")
X2nd_Place_Men_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Men_Over_50_calib.csv")
X2nd_Place_Women_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Women_calib.csv")
X2nd_Place_Women_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Women_Under_50_calib.csv")
X2nd_Place_Women_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Women_Over_50_calib.csv")
X2nd_Place_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Age_under_50_calib.csv")
X2nd_Place_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/2nd Place/Age_over_50_calib.csv")


X3rd_place_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Entire Dataset_calib.csv")
X3rd_place_Men_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Men_calib.csv")
X3rd_place_Men_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Men_Under_50_calib.csv")
X3rd_place_Men_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Men_Over_50_calib.csv")
X3rd_Place_Women_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Women_calib.csv")
X3rd_place_Women_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Women_Under_50_calib.csv")
X3rd_place_Women_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Women_Over_50_calib.csv")
X3rd_Place_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Age_under_50_calib.csv")
X3rd_Place_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/3rd Place/Age_over_50_calib.csv")


ERM_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Entire Dataset_calib.csv")
ERM_Men_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Men_calib.csv")
ERM_Men_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Men_Under_50_calib.csv")
ERM_Men_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Men_Over_50_calib.csv")
ERM_Women_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Women_calib.csv")
ERM_Women_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Women_Under_50_calib.csv")
ERM_Women_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Women_Over_50_calib.csv")
ERM_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Age_under_50_calib.csv")
ERM_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/ISIC2020/ROC Plots/ERM/Age_over_50_calib.csv")



roc1 <- roc(ADAE_Men_Under_50_calib$y_true, ADAE_Men_Under_50_calib$y_pred)
roc2 <- roc(ADAE_Women_Under_50_calib$y_true, ADAE_Women_Under_50_calib$y_pred)
roc3 <- roc(X2nd_Place_Women_Under_50_calib$y_true, X2nd_Place_Women_Under_50_calib$y_pred)
roc4 <- roc(X2nd_Place_Men_Under_50_calib$y_true, X2nd_Place_Men_Under_50_calib$y_pred)
roc5 <- roc(X2nd_Place_Women_Over_50_calib$y_true, X2nd_Place_Women_Over_50_calib$y_pred)
roc6 <- roc(X2nd_Place_Men_Over_50_calib$y_true, X2nd_Place_Men_Over_50_calib$y_pred)
roc8 <- roc(X3rd_Place_Men_Over_50_calib$y_true, X3rd_Place_Men_Over_50_calib$y_pred)
roc7 <- roc(X3rd_Place_Women_Over_50_calib$y_true, X3rd_Place_Women_Over_50_calib$y_pred)
roc9 <- roc(X3rd_Place_Women_Under_50_calib$y_true, X3rd_Place_Women_Under_50_calib$y_pred)
roc10 <- roc(X3rd_Place_Men_Under_50_calib$y_true, X3rd_Place_Men_Under_50_calib$y_pred)
roc11 <- roc(ERM_Women_Under_50_calib$y_true, ERM_Women_Under_50_calib$y_pred)
roc12 <- roc(ERM_Men_Under_50_calib$y_true, ERM_Men_Under_50_calib$y_pred)
roc13 <- roc(ERM_Women_Over_50_calib$y_true, ERM_Women_Over_50_calib$y_pred)
roc14 <- roc(ERM_Men_Over_50_calib$y_true, ERM_Men_Over_50_calib$y_pred)
roc15 <- roc(ADAE_Women_Over_50_calib$y_true, ADAE_Women_Over_50_calib$y_pred)
roc16 <- roc(ADAE_Men_Over_50_calib$y_true, ADAE_Men_Over_50_calib$y_pred)
roc17 <- roc(ADAE_Entire_Dataset_calib$y_true, ADAE_Entire_Dataset_calib$y_pred)
roc18 <- roc(ADAE_Men_calib$y_true, ADAE_Men_calib$y_pred)
roc19 <- roc(ADAE_Women_calib$y_true, ADAE_Women_calib$y_pred)
roc20 <- roc(X2nd_Place_Entire_Dataset_calib$y_true, X2nd_Place_Entire_Dataset_calib$y_pred)
roc21 <- roc(X2nd_Place_Men_calib$y_true,X2nd_Place_Men_calib$y_pred)
roc22 <- roc(X2nd_Place_Women_calib$y_true, X2nd_Place_Women_calib$y_pred)
roc23 <- roc(X3rd_place_Entire_Dataset_calib$y_true, X3rd_place_Entire_Dataset_calib$y_pred)
roc24 <- roc(X3rd_place_Men_calib$y_true, X3rd_place_Men_calib$y_pred)
roc25 <- roc(X3rd_Place_Women_calib$y_true, X3rd_Place_Women_calib$y_pred)
roc26 <- roc(ERM_Entire_Dataset_calib$y_true, ERM_Entire_Dataset_calib$y_pred)
roc27 <- roc(ADAE_Over_50_calib$y_true, ADAE_Over_50_calib$y_pred)
roc28 <- roc(ADAE_Under_50_calib$y_true, ADAE_Under_50_calib$y_pred)
roc29 <- roc(X3rd_Place_Over_50_calib$y_true, X3rd_Place_Over_50_calib$y_pred)
roc30 <- roc(X3rd_Place_Under_50_calib$y_true, X3rd_Place_Under_50_calib$y_pred)
roc31 <- roc(ERM_Women_calib$y_true, ERM_Women_calib$y_pred)
roc32 <- roc(ERM_Men_calib$y_true, ERM_Men_calib$y_pred)
roc33 <- roc(ERM_Over_50_calib$y_true, ERM_Over_50_calib$y_pred)
roc34 <- roc(ERM_Under_50_calib$y_true, ERM_Under_50_calib$y_pred)
roc35 <- roc(X2nd_Place_Over_50_calib$y_true, X2nd_Place_Over_50_calib$y_pred)
roc36 <- roc(X2nd_Place_Under_50_calib$y_true, X2nd_Place_Under_50_calib$y_pred)



roc17
roc20 
roc23 
roc26


roc28
roc27
roc19
roc18

roc36
roc35
roc22
roc21

roc30
roc29
roc25
roc24

roc34
roc33
roc31
roc32


# look at TPR and TNR distribution over threshold
matplot(data.frame(roc1$sensitivities, roc1$specificities), x = roc1$thresholds, type='l', xlab = 'threshold', ylab='TPR, TNR')
legend('bottomright', legend=c('TPR', 'TNR'), lty=1:2, col=1:2)
NROW(roc1$sensitivities)
NCOL(roc1$sensitivities)
NROW(roc1$specificities)
NCOL(roc1$specificities)
NROW(roc1$thresholds)
NCOL(roc1$thresholds)



#ADAE Men Under 50 vs Women Under 50
roc.test(roc1,roc2, paired=FALSE, method="delong")
roc.test(roc2, roc1, paired=FALSE, method="specificity", specificity=0.95)
#ADAE Men Over 50 vs Women Over 50
roc.test(roc15,roc16, paired=FALSE, method="delong")
roc.test(roc15, roc16, paired=FALSE, method="specificity", specificity=0.95)


#2nd Place Men Under 50 vs Women Under 50
roc.test(roc3,roc4, paired=FALSE, method="delong")
roc.test(roc3, roc4, paired=FALSE, method="specificity", specificity=0.95)
#2nd Place Men Over 50 vs Women Over 50
roc.test(roc5,roc6, paired=FALSE, method="delong")
roc.test(roc5, roc6, paired=FALSE, method="specificity", specificity=0.95)


#3rd Place Men Under 50 vs Women Under 50
roc.test(roc9,roc10, paired=FALSE, method="delong")
roc.test(roc9, roc10, paired=FALSE, method="specificity", specificity=0.95)
#3rd Place Men Over 50 vs Women Over 50
roc.test(roc7,roc8, paired=FALSE, method="delong")
roc.test(roc7, roc8, paired=FALSE, method="specificity", specificity=0.95)


#ERM Men Under 50 vs Women Under 50
roc.test(roc9,roc10, paired=FALSE, method="delong")
roc.test(roc9, roc10, paired=FALSE, method="specificity", specificity=0.95)
#ERM Men Over 50 vs Women Over 50
roc.test(roc7,roc8, paired=FALSE, method="delong")
roc.test(roc7, roc8, paired=FALSE, method="specificity", specificity=0.95)



########################### Comparing Models by Subgroup ################################

#ADAE Everyone vs 2nd Place Everyone
roc.test(roc17,roc20, paired=TRUE, method="delong")
roc.test(roc17,roc20, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Men vs 2nd Place Men
roc.test(roc18,roc21, paired=TRUE, method="delong")
roc.test(roc18,roc21, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Women vs 2nd Place Women
roc.test(roc19,roc22, paired=TRUE, method="delong")
roc.test(roc19,roc22, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Men Over 50 vs 2nd Place Men Over 50
roc.test(roc16,roc6, paired=TRUE, method="delong")
roc.test(roc16,roc6, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Women Over 50 vs 2nd Place Women Over 50
roc.test(roc15,roc5, paired=TRUE, method="delong")
roc.test(roc15,roc5, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Men Under 50 vs 2nd Place Men Under 50
roc.test(roc1,roc4, paired=TRUE, method="delong")
roc.test(roc1,roc4, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Women Under 50 vs 2nd Place Women Under 50
roc.test(roc2,roc3, paired=TRUE, method="delong")
roc.test(roc2,roc3, paired=TRUE, method="specificity", specificity=0.95)



#2nd Place Everyone vs 3rd Place Everyone
roc.test(roc20,roc23, paired=TRUE, method="delong")
roc.test(roc20,roc23, paired=TRUE, method="specificity", specificity=0.95)

#2nd Place Men vs 3rd Place Men
roc.test(roc21,roc24,paired=TRUE, method="delong")
roc.test(roc21,roc24,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Women vs 3rd Place Women
roc.test(roc22,roc25,paired=TRUE, method="delong")
roc.test(roc22,roc25,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Men Over 50 vs 3rd Place Men Over 50
roc.test(roc6, roc8,paired=TRUE,  method="delong")
roc.test(roc6, roc8,paired=TRUE,  method="specificity", specificity=0.95)

#2nd Place Women Over 50 vs vs 3rd Place Women Over 50
roc.test(roc5, roc7,paired=TRUE,  method="delong")
roc.test(roc5, roc7,paired=TRUE,  method="specificity", specificity=0.95)

#2nd Place Men Under 50 vs 3rd Place Men Under 50
roc.test(roc4, roc10,paired=TRUE,  method="delong")
roc.test(roc4, roc10,paired=TRUE,  method="specificity", specificity=0.95)

#2nd Place Women Under 50 vs 3rd Place Women Under 50
roc.test(roc3, roc9,paired=TRUE,  method="delong")
roc.test(roc3, roc9,paired=TRUE,  method="specificity", specificity=0.95)




#ADAE Everyone vs 3rd Place Everyone
roc.test(roc17,roc23, paired=TRUE, method="delong")
roc.test(roc17,roc23, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Men vs 3rd Place Men
roc.test(roc18,roc24,paired=TRUE, method="delong")
roc.test(roc18,roc24,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women vs 3rd Place Women
roc.test(roc19,roc25,paired=TRUE, method="delong")
roc.test(roc19,roc25,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Men Over 50 vs 3rd Place Men Over 50
roc.test(roc16,roc8,paired=TRUE, method="delong")
roc.test(roc16,roc8,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women Over 50 vs 3rd Place Women Over 50
roc.test(roc15,roc7,paired=TRUE, method="delong")
roc.test(roc15,roc7,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Men Under 50 vs 3rd Place Men Under 50
roc.test(roc1,roc10,paired=TRUE, method="delong")
roc.test(roc1,roc10,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women Under 50 vs 3rd Place Women Under 50
roc.test(roc2,roc9,paired=TRUE, method="sensitivity", sensitivity=0.95)
roc.test(roc2,roc9,paired=TRUE, method="sensitivity", sensitivity=0.95)


#ADAE Everyone vs ERM Everyone
res <- roc.test(roc17,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc17,roc26, paired=TRUE, method="specificity", specificity=0.95)

#ADAE Men vs ERM Men
res <- roc.test(roc18,roc32,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc18,roc32,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women vs ERM Women
res <- roc.test(roc19,roc31,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc19,roc31,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Men Over 50 vs ERM Men Over 50
res <- roc.test(roc16,roc14,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc16,roc14,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women Over 50 vs ERM Women Over 50
res <- roc.test(roc15,roc13,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc15,roc13,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Men Under 50 vs ERM Men Under 50
res <- roc.test(roc1,roc12,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc1,roc12,paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE Women Under 50 vs ERM Women Under 50
res <- roc.test(roc2,roc11,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc2,roc11,paired=TRUE, method="sensitivity", sensitivity=0.95)




#2nd Place Everyone vs ERM Everyone
res <- roc.test(roc20,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc17,roc26, paired=TRUE, method="specificity", specificity=0.95)

#2nd Place Men vs ERM Men
res <- roc.test(roc21,roc32,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc18,roc32,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Women vs ERM Women
res <- roc.test(roc22,roc31,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc19,roc31,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Men Over 50 vs ERM Men Over 50
res <- roc.test(roc6,roc14,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc16,roc14,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Women Over 50 vs ERM Women Over 50
res <- roc.test(roc5,roc13,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc15,roc13,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Men Under 50 vs ERM Men Under 50
res <- roc.test(roc4,roc12,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc1,roc12,paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place Women Under 50 vs ERM Women Under 50
res <- roc.test(roc3,roc11,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc2,roc11,paired=TRUE, method="sensitivity", sensitivity=0.95)


#3rd Place Everyone vs ERM Everyone
res <- roc.test(roc23,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc23,roc26, paired=TRUE, method="specificity", specificity=0.95)

#3rd Place Men vs ERM Men
res <- roc.test(roc24,roc32,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc18,roc32,paired=TRUE, method="sensitivity", sensitivity=0.95)

#3rd Place Women vs ERM Women
res <- roc.test(roc25,roc31,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc19,roc31,paired=TRUE, method="sensitivity", sensitivity=0.95)

#3rd Place Men Over 50 vs ERM Men Over 50
res <- roc.test(roc8,roc14,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc8,roc14,paired=TRUE, method="sensitivity", sensitivity=0.95)

#3rd Place Women Over 50 vs ERM Women Over 50
res <- roc.test(roc7,roc13,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc15,roc13,paired=TRUE, method="sensitivity", sensitivity=0.95)

#3rd Place Men Under 50 vs ERM Men Under 50
res <- roc.test(roc10,roc12,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc1,roc12,paired=TRUE, method="sensitivity", sensitivity=0.95)

#3rd Place Women Under 50 vs ERM Women Under 50
res <- roc.test(roc9,roc11,paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)
roc.test(roc2,roc11,paired=TRUE, method="sensitivity", sensitivity=0.95)

#95 pct sensitivity threshold of each model
ind <- which(c(roc17$sensitivities) >= 0.95)
roc17$sensitivities[tail(ind, n=1)] #0.9501916
roc17$specificities[tail(ind, n=1)] #0.7055312
thresh_ADAE <- roc17$thresholds[tail(ind, n=1)]
thresh_ADAE <- 0.004566614

ind <- which(c(roc20$sensitivities) >= 0.95)
roc20$sensitivities[tail(ind, n=1)] #0.9501916
roc20$specificities[tail(ind, n=1)] #0.7697043
thresh_2nd_place <- roc20$thresholds[tail(ind, n=1)]
thresh_2nd_place <- 0.006825

ind <- which(c(roc23$sensitivities) >= 0.95)
roc23$sensitivities[tail(ind, n=1)] #0.9501916
roc23$specificities[tail(ind, n=1)] #0.7860274
thresh_3rd_place <- roc23$thresholds[tail(ind, n=1)]
thresh_3rd_place <- 0.04009964

ind <- which(c(roc26$sensitivities) >= 0.95)
roc26$sensitivities[tail(ind, n=1)] #0.9501916
roc26$specificities[tail(ind, n=1)] #0.4530361
thresh_ERM <- roc26$thresholds[tail(ind, n=1)]
thresh_ERM <- 0.00394839

#thresh_avg <- (0.004566614 + 0.006825 + 0.04009964)/3
#thresh_avg #0.01716375

#Total lesions and total melanomas
identical(ADAE_Men_calib$y_true,X2nd_Place_Men_calib$y_true)
identical(ADAE_Women_calib$y_true,X2nd_Place_Women_calib$y_true)

print(NROW(which(c(ADAE_Men_calib$y_true)==1))) #171
print(NROW(which(c(ADAE_Women_calib$y_true)==1))) #90

print(NROW(which(c(ADAE_Under_50_calib$y_true)==1))) #67
print(NROW(which(c(ADAE_Over_50_calib$y_true)==1))) #194

#False Positives, Sensitivity, Specificity at 95% cutoff
label <- ifelse(ADAE_Entire_Dataset_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Entire_Dataset_calib$y_true), positive = '1') #3157  FPs, Sensitivity : 0.95019, Specificity : 0.70553

label <- ifelse(X2nd_Place_Entire_Dataset_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Entire_Dataset_calib$y_true), positive = '1') #2469   FPs, Sensitivity : 0.95019, Specificity : 0.76970 

label <- ifelse(X3rd_place_Entire_Dataset_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_place_Entire_Dataset_calib$y_true), positive = '1') #2294 FPs, Sensitivity : 0.95019, Specificity : 0.78603

label <- ifelse(ERM_Entire_Dataset_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Entire_Dataset_calib$y_true), positive = '1') #5864 FPs, Sensitivity : 0.95019, Specificity : 0.45304









label <- ifelse(ADAE_Men_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Men_calib$y_true), positive = '1') #1850 FPs, sen 0.959, spec 0.695

label <- ifelse(ADAE_Women_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Women_calib$y_true), positive = '1') #1307 FPs, Sensitivity : 0.93333, Specificity : 0.71814

label <- ifelse(X2nd_Place_Men_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Men_calib$y_true), positive = '1') #1451 FPs, Sensitivity : 0.96491, Specificity : 0.76151

label <- ifelse(X2nd_Place_Women_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Women_calib$y_true), positive = '1') #1018 FPs, Sensitivity : 0.92222, Specificity : 0.78046

label <- ifelse(X3rd_place_Men_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_place_Men_calib$y_true), positive = '1') #1427 FPs, Sensitivity : 0.97076, Specificity : 0.76545

label <- ifelse(X3rd_Place_Women_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Women_calib$y_true), positive = '1') #867 FPs, Sensitivity : 0.91111, Specificity : 0.81303

label <- ifelse(ERM_Men_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Men_calib$y_true), positive = '1') #3412 FPs, Sensitivity : 0.95322, Specificity : 0.43918

label <- ifelse(ERM_Women_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Women_calib$y_true), positive = '1') #2452 FPs, Sensitivity : 0.94444, Specificity : 0.47121








label <- ifelse(ADAE_Under_50_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Under_50_calib$y_true), positive = '1') #1601 FPs, Sensitivity : 0.94030, Specificity : 0.69441

label <- ifelse(ADAE_Over_50_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Over_50_calib$y_true), positive = '1') #1556 FPs, Sensitivity : 0.94030, Specificity : 0.69441

label <- ifelse(X2nd_Place_Under_50_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Under_50_calib$y_true), positive = '1') #1113 FPs,  Sensitivity : 0.94030, Specificity : 0.7875

label <- ifelse(X2nd_Place_Over_50_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Over_50_calib$y_true), positive = '1') #1356 FPs, Sensitivity : 0.95361, Specificity : 0.75265

label <- ifelse(X3rd_Place_Under_50_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Under_50_calib$y_true), positive = '1') #1427 FPs, Sensitivity : 0.97076, Specificity : 0.76545

label <- ifelse(X3rd_Place_Over_50_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Over_50_calib$y_true), positive = '1') #867 FPs, Sensitivity : 0.89552, Specificity : 0.82878

label <- ifelse(ERM_Under_50_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Under_50_calib$y_true), positive = '1') #3002 FPs, Sensitivity : 0.97015, Specificity : 0.42699

label <- ifelse(ERM_Over_50_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Over_50_calib$y_true), positive = '1') #2862 FPs, Sensitivity : 0.94330, Specificity : 0.47793  


check <- read_csv("/work/jdy/brandon/ISIC_audit/models/ADAE/gttest.csv")
class(check)
Men_Under_50 <- check[check$sex == 'male'  & check$age_approx <50,]
Men_Under_50
Men_Over_50 <- check[check$sex == 'male'  & check$age_approx >=50,]
Men_Over_50
Men <- check[check$sex == 'male']
Men
