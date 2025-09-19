library(pROC)
library(readr)
library(caret)


##########################################################################################################################
######################################### PROVE-AI DATASETS ##############################################################
##########################################################################################################################

#the analysis is being done by Age = 65. the variables have age =50 just in name only (it was easier to do this since I copied this code from the matching isic file.)


ADAE_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Entire Dataset_calib.csv")
ADAE_Men_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Men_calib.csv")
ADAE_Women_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Women_calib.csv")
ADAE_Men_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Men_FST_1_calib.csv")
ADAE_Women_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Women_FST_1_calib.csv")
ADAE_Men_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Men_FST_2_calib.csv")
ADAE_Women_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Women_FST_2_calib.csv")
ADAE_Over_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Over_65_FST_1_calib.csv")
ADAE_Under_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Under_65_FST_1_calib.csv")
ADAE_Over_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Over_65_FST_2_calib.csv")
ADAE_Under_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Under_65_FST_2_calib.csv")
ADAE_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Age_under_65_calib.csv")
ADAE_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/Age_over_65_calib.csv")
ADAE_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/FST_1_calib.csv")
ADAE_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/FST_2_calib.csv")
ADAE_FST_3_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/FST_3_calib.csv")
ADAE_FST_4_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/1st Place/FST_4_calib.csv")


X2nd_Place_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Entire Dataset_calib.csv")
X2nd_Place_Men_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Men_calib.csv")
X2nd_Place_Women_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Women_calib.csv")
X2nd_Place_Men_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Men_FST_1_calib.csv")
X2nd_Place_Women_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Women_FST_1_calib.csv")
X2nd_Place_Men_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Men_FST_2_calib.csv")
X2nd_Place_Women_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Women_FST_2_calib.csv")
X2nd_Place_Over_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Over_65_FST_1_calib.csv")
X2nd_Place_Under_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Under_65_FST_1_calib.csv")
X2nd_Place_Over_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Over_65_FST_2_calib.csv")
X2nd_Place_Under_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Under_65_FST_2_calib.csv")
X2nd_Place_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Age_under_65_calib.csv")
X2nd_Place_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/Age_over_65_calib.csv")
X2nd_Place_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/FST_1_calib.csv")
X2nd_Place_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/FST_2_calib.csv")
X2nd_Place_FST_3_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/FST_3_calib.csv")
X2nd_Place_FST_4_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/2nd Place/FST_4_calib.csv")


X3rd_Place_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Entire Dataset_calib.csv")
X3rd_Place_Men_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Men_calib.csv")
X3rd_Place_Women_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Women_calib.csv")
X3rd_Place_Men_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Men_FST_1_calib.csv")
X3rd_Place_Women_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Women_FST_1_calib.csv")
X3rd_Place_Men_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Men_FST_2_calib.csv")
X3rd_Place_Women_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Women_FST_2_calib.csv")
X3rd_Place_Over_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Over_65_FST_1_calib.csv")
X3rd_Place_Under_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Under_65_FST_1_calib.csv")
X3rd_Place_Over_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Over_65_FST_2_calib.csv")
X3rd_Place_Under_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Under_65_FST_2_calib.csv")
X3rd_Place_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Age_under_65_calib.csv")
X3rd_Place_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/Age_over_65_calib.csv")
X3rd_Place_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/FST_1_calib.csv")
X3rd_Place_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/FST_2_calib.csv")
X3rd_Place_FST_3_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/FST_3_calib.csv")
X3rd_Place_FST_4_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/3rd Place/FST_4_calib.csv")


ERM_Entire_Dataset_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Entire Dataset_calib.csv")
ERM_Men_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Men_calib.csv")
ERM_Women_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Women_calib.csv")
ERM_Men_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Men_FST_1_calib.csv")
ERM_Women_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Women_FST_1_calib.csv")
ERM_Men_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Men_FST_2_calib.csv")
ERM_Women_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Women_FST_2_calib.csv")
ERM_Over_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Over_65_FST_1_calib.csv")
ERM_Under_50_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Under_65_FST_1_calib.csv")
ERM_Over_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Over_65_FST_2_calib.csv")
ERM_Under_50_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Under_65_FST_2_calib.csv")
ERM_Under_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Age_under_65_calib.csv")
ERM_Over_50_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/Age_over_65_calib.csv")
ERM_FST_1_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/FST_1_calib.csv")
ERM_FST_2_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/FST_2_calib.csv")
ERM_FST_3_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/FST_3_calib.csv")
ERM_FST_4_calib <- read_csv("/work/jdy/brandon/metrics/prove-ai/ROC Plots/ERM/FST_4_calib.csv")




roc1 <- roc(ADAE_Under_50_FST_1_calib$y_true, ADAE_Under_50_FST_1_calib$y_pred)
roc2 <- roc(ADAE_Under_50_FST_2_calib$y_true, ADAE_Under_50_FST_2_calib$y_pred)
roc3 <- roc(ADAE_Over_50_FST_1_calib$y_true, ADAE_Over_50_FST_1_calib$y_pred)
roc4 <- roc(ADAE_Over_50_FST_2_calib$y_true, ADAE_Over_50_FST_2_calib$y_pred)
roc5 <- roc(ADAE_Men_FST_1_calib$y_true, ADAE_Men_FST_1_calib$y_pred)
roc6 <- roc(ADAE_Men_FST_2_calib$y_true, ADAE_Men_FST_2_calib$y_pred)
roc7 <- roc(ADAE_Women_FST_1_calib$y_true, ADAE_Women_FST_1_calib$y_pred)
roc8 <- roc(ADAE_Women_FST_2_calib$y_true, ADAE_Women_FST_2_calib$y_pred)

roc9 <- roc(X2nd_Place_Under_50_FST_1_calib$y_true, X2nd_Place_Under_50_FST_1_calib$y_pred)
roc10 <- roc(X2nd_Place_Under_50_FST_2_calib$y_true, X2nd_Place_Under_50_FST_2_calib$y_pred)
roc11 <- roc(X2nd_Place_Over_50_FST_1_calib$y_true, X2nd_Place_Over_50_FST_1_calib$y_pred)
roc12 <- roc(X2nd_Place_Over_50_FST_2_calib$y_true, X2nd_Place_Over_50_FST_2_calib$y_pred)
roc13 <- roc(X2nd_Place_Men_FST_1_calib$y_true, X2nd_Place_Men_FST_1_calib$y_pred)
roc14 <- roc(X2nd_Place_Men_FST_2_calib$y_true, X2nd_Place_Men_FST_2_calib$y_pred)
roc15 <- roc(X2nd_Place_Women_FST_1_calib$y_true, X2nd_Place_Women_FST_1_calib$y_pred)
roc16 <- roc(X2nd_Place_Women_FST_2_calib$y_true, X2nd_Place_Women_FST_2_calib$y_pred)

roc17 <- roc(X3rd_Place_Under_50_FST_1_calib$y_true, X3rd_Place_Under_50_FST_1_calib$y_pred)
roc18 <- roc(X3rd_Place_Under_50_FST_2_calib$y_true, X3rd_Place_Under_50_FST_2_calib$y_pred)
roc19 <- roc(X3rd_Place_Over_50_FST_1_calib$y_true, X3rd_Place_Over_50_FST_1_calib$y_pred)
roc20 <- roc(X3rd_Place_Over_50_FST_2_calib$y_true, X3rd_Place_Over_50_FST_2_calib$y_pred)
roc21 <- roc(X3rd_Place_Men_FST_1_calib$y_true, X3rd_Place_Men_FST_1_calib$y_pred)
roc22 <- roc(X3rd_Place_Men_FST_2_calib$y_true, X3rd_Place_Men_FST_2_calib$y_pred)
roc23 <- roc(X3rd_Place_Women_FST_1_calib$y_true, X3rd_Place_Women_FST_1_calib$y_pred)
roc24 <- roc(X3rd_Place_Women_FST_2_calib$y_true, X3rd_Place_Women_FST_2_calib$y_pred)

roc25 <- roc(ERM_Under_50_FST_1_calib$y_true, ERM_Under_50_FST_1_calib$y_pred)
roc26 <- roc(ERM_Under_50_FST_2_calib$y_true, ERM_Under_50_FST_2_calib$y_pred)
roc27 <- roc(ERM_Over_50_FST_1_calib$y_true, ERM_Over_50_FST_1_calib$y_pred)
roc28 <- roc(ERM_Over_50_FST_2_calib$y_true, ERM_Over_50_FST_2_calib$y_pred)
roc29 <- roc(ERM_Men_FST_1_calib$y_true, ERM_Men_FST_1_calib$y_pred)
roc30 <- roc(ERM_Men_FST_2_calib$y_true, ERM_Men_FST_2_calib$y_pred)
roc31 <- roc(ERM_Women_FST_1_calib$y_true, ERM_Women_FST_1_calib$y_pred)
roc32 <- roc(ERM_Women_FST_2_calib$y_true, ERM_Women_FST_2_calib$y_pred)

roc33 <- roc(ADAE_Entire_Dataset_calib$y_true, ADAE_Entire_Dataset_calib$y_pred)
roc34 <- roc(X2nd_Place_Entire_Dataset_calib$y_true, X2nd_Place_Entire_Dataset_calib$y_pred)
roc35 <- roc(X3rd_Place_Entire_Dataset_calib$y_true, X3rd_Place_Entire_Dataset_calib$y_pred)
roc36 <- roc(ERM_Entire_Dataset_calib$y_true, ERM_Entire_Dataset_calib$y_pred)

roc37 <- roc(ADAE_FST_1_calib$y_true, ADAE_FST_1_calib$y_pred)
roc38 <- roc(ADAE_FST_2_calib$y_true, ADAE_FST_2_calib$y_pred)
roc39 <- roc(ADAE_FST_3_calib$y_true, ADAE_FST_3_calib$y_pred)
roc40 <- roc(ADAE_FST_4_calib$y_true, ADAE_FST_4_calib$y_pred)
roc41 <- roc(X2nd_Place_FST_1_calib$y_true, X2nd_Place_FST_1_calib$y_pred)
roc42 <- roc(X2nd_Place_FST_2_calib$y_true, X2nd_Place_FST_2_calib$y_pred)
roc43 <- roc(X2nd_Place_FST_3_calib$y_true, X2nd_Place_FST_3_calib$y_pred)
roc44 <- roc(X2nd_Place_FST_4_calib$y_true, X2nd_Place_FST_4_calib$y_pred)
roc45 <- roc(X3rd_Place_FST_1_calib$y_true, X3rd_Place_FST_1_calib$y_pred)
roc46 <- roc(X3rd_Place_FST_2_calib$y_true, X3rd_Place_FST_2_calib$y_pred)
roc47 <- roc(X3rd_Place_FST_3_calib$y_true, X3rd_Place_FST_3_calib$y_pred)
roc48 <- roc(X3rd_Place_FST_4_calib$y_true, X3rd_Place_FST_4_calib$y_pred)
roc49 <- roc(ERM_FST_1_calib$y_true, ERM_FST_1_calib$y_pred)
roc50 <- roc(ERM_FST_2_calib$y_true, ERM_FST_2_calib$y_pred)
roc51 <- roc(ERM_FST_3_calib$y_true, ERM_FST_3_calib$y_pred)
roc52 <- roc(ERM_FST_4_calib$y_true, ERM_FST_4_calib$y_pred)

roc53 <- roc(ADAE_Men_calib$y_true, ADAE_Men_calib$y_pred)
roc54 <- roc(ADAE_Women_calib$y_true, ADAE_Women_calib$y_pred)
roc55 <- roc(ADAE_Under_50_calib$y_true, ADAE_Under_50_calib$y_pred)
roc56 <- roc(ADAE_Over_50_calib$y_true, ADAE_Over_50_calib$y_pred) 

roc57 <- roc(X2nd_Place_Men_calib$y_true, X2nd_Place_Men_calib$y_pred)
roc58 <- roc(X2nd_Place_Women_calib$y_true, X2nd_Place_Women_calib$y_pred)
roc59 <- roc(X2nd_Place_Under_50_calib$y_true, X2nd_Place_Under_50_calib$y_pred)
roc60 <- roc(X2nd_Place_Over_50_calib$y_true, X2nd_Place_Over_50_calib$y_pred)

roc61 <- roc(X3rd_Place_Men_calib$y_true, X3rd_Place_Men_calib$y_pred)
roc62 <- roc(X3rd_Place_Women_calib$y_true, X3rd_Place_Women_calib$y_pred)
roc63 <- roc(X3rd_Place_Under_50_calib$y_true, X3rd_Place_Under_50_calib$y_pred)
roc64 <- roc(X3rd_Place_Over_50_calib$y_true, X3rd_Place_Over_50_calib$y_pred)

roc65 <- roc(ERM_Men_calib$y_true, ERM_Men_calib$y_pred)
roc66 <- roc(ERM_Women_calib$y_true, ERM_Women_calib$y_pred)
roc67 <- roc(ERM_Under_50_calib$y_true, ERM_Under_50_calib$y_pred)
roc68 <- roc(ERM_Over_50_calib$y_true, ERM_Over_50_calib$y_pred) 


roc33 
roc34 
roc35 
roc36 


roc55 
roc56 
roc54 
roc53 
roc37 
roc38 
roc39 
roc40 

roc59 
roc60 
roc58 
roc57
roc41 
roc42 
roc43 
roc44 

roc63 
roc64 
roc62 
roc61 
roc45 
roc46 
roc47 
roc48 

roc67 
roc68 
roc66 
roc65 
roc49 
roc50 
roc51 
roc52 

#ADAE FST1 Under 50 vs FST2 Under 50
roc.test(roc1,roc2, paired=FALSE, method="delong")
roc.test(roc2, roc1, paired=FALSE, method="specificity", specificity=0.95)
#ADAE FST1 Over 50 vs FST2 Over 50
roc.test(roc3,roc4, paired=FALSE, method="delong")
roc.test(roc3, roc4, paired=FALSE, method="specificity", specificity=0.95)
#ADAE FST1 Men vs FST2 Men
roc.test(roc5,roc6, paired=FALSE, method="delong")
roc.test(roc5, roc6, paired=FALSE, method="specificity", specificity=0.95)
#ADAE FST1 Women vs FST2 Women
roc.test(roc7,roc8, paired=FALSE, method="delong")
roc.test(roc7, roc8, paired=FALSE, method="specificity", specificity=0.95)


#2nd Place FST1 Under 50 vs FST2 Under 50
roc.test(roc9,roc10, paired=FALSE, method="delong")
roc.test(roc9, roc10, paired=FALSE, method="specificity", specificity=0.95)
#2nd Place FST1 Over 50 vs FST2 Over 50
roc.test(roc11,roc12, paired=FALSE, method="delong")
roc.test(roc11, roc12, paired=FALSE, method="specificity", specificity=0.95)
#2nd Place FST1 Men vs FST2 Men
roc.test(roc13,roc14, paired=FALSE, method="delong")
roc.test(roc13, roc14, paired=FALSE, method="specificity", specificity=0.95)
#2nd Place FST1 Women vs FST2 Women
roc.test(roc15,roc16, paired=FALSE, method="delong")
roc.test(roc15, roc16, paired=FALSE, method="specificity", specificity=0.95)

#3rd Place FST1 Under 50 vs FST2 Under 50
roc.test(roc17,roc18, paired=FALSE, method="delong")
roc.test(roc17, roc18, paired=FALSE, method="specificity", specificity=0.95)
#3rd Place FST1 Over 50 vs FST2 Over 50
roc.test(roc19,roc20, paired=FALSE, method="delong")
roc.test(roc19, roc20, paired=FALSE, method="specificity", specificity=0.95)
#3rd Place FST1 Men vs FST2 Men
roc.test(roc21,roc22, paired=FALSE, method="delong")
roc.test(roc21, roc22, paired=FALSE, method="specificity", specificity=0.95)
#3rd Place FST1 Women vs FST2 Women
roc.test(roc23,roc24, paired=FALSE, method="delong")
roc.test(roc23, roc24, paired=FALSE, method="specificity", specificity=0.95)

#ERM FST1 Under 50 vs FST2 Under 50
roc.test(roc25,roc26, paired=FALSE, method="delong")
roc.test(roc25, roc26, paired=FALSE, method="specificity", specificity=0.95)
#ERM FST1 Over 50 vs FST2 Over 50
roc.test(roc27,roc28, paired=FALSE, method="delong")
roc.test(roc27, roc28, paired=FALSE, method="specificity", specificity=0.95)
#ERM FST1 Men vs FST2 Men
roc.test(roc29,roc30, paired=FALSE, method="delong")
roc.test(roc29, roc30, paired=FALSE, method="specificity", specificity=0.95)
#ERM FST1 Women vs FST2 Women
roc.test(roc31,roc32, paired=FALSE, method="delong")
roc.test(roc31, roc32, paired=FALSE, method="specificity", specificity=0.95)


########################### Comparing Models by Subgroup ################################

#ADAE Everyone vs 2nd Place Everyone
roc.test(roc33,roc34, paired=TRUE, method="delong")
roc.test(roc33,roc34, paired=TRUE, method="sensitivity", sensitivity=0.95)


#ADAE FST1 Men vs 2nd Place FST 1 Men
roc.test(roc5,roc13, paired=TRUE, method="delong")
roc.test(roc5,roc13, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Men vs 2nd Place FST 2 Men
roc.test(roc6,roc14, paired=TRUE, method="delong")
roc.test(roc6, roc14, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST1 Women vs 2nd Place FST 1 Women
roc.test(roc7,roc15, paired=TRUE, method="delong")
roc.test(roc7,roc15, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Women vs 2nd Place FST 2 Women
roc.test(roc8,roc16, paired=TRUE, method="delong")
roc.test(roc8,roc16, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 1 Under 50 vs 2nd Place FST 1 Under 50
roc.test(roc1,roc9, paired=TRUE, method="delong")
roc.test(roc1,roc9, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Under 50 vs 2nd Place FST 2 Under 50
roc.test(roc2,roc10, paired=TRUE, method="delong")
roc.test(roc2,roc10, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 1 Over 50 vs 2nd Place FST 1 Over 50
roc.test(roc3,roc11, paired=TRUE, method="delong")
roc.test(roc3,roc11, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Over 50 vs 2nd Place FST 2 Over 50
roc.test(roc4,roc12, paired=TRUE, method="delong")
roc.test(roc4,roc12, paired=TRUE, method="sensitivity", sensitivity=0.95)





#2nd Place Everyone vs 3rd Place Everyone
roc.test(roc34,roc35, paired=TRUE, method="delong")
roc.test(roc34,roc35, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 1 Men vs 3rd Place FST 1 Men
roc.test(roc13,roc21, paired=TRUE, method="delong")
roc.test(roc13,roc21, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 2 Men vs 3rd Place FST 2 Men
roc.test(roc14,roc22, paired=TRUE, method="delong")
roc.test(roc14, roc22, paired=TRUE, method="sensitivity", sensitivity=0.95)

#=2nd Place FST 1 Women vs 3rd Place FST 1 Women
roc.test(roc15,roc23, paired=TRUE, method="delong")
roc.test(roc15,roc23, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 2 Women vs 3rd Place FST 2 Women
roc.test(roc16,roc24, paired=TRUE, method="delong")
roc.test(roc16,roc24, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 1 Under 50 vs 3rd Place FST 1 Under 50
roc.test(roc9,roc17, paired=TRUE, method="delong")
roc.test(roc9,roc17, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 2 Under 50 vs 3rd Place FST 2 Under 50
roc.test(roc10,roc18, paired=TRUE, method="delong")
roc.test(roc10,roc18, paired=TRUE, method="sensitivity", sensitivity=0.95)

#=2nd Place FST 1 Over 50 vs 3rd Place FST 1 Over 50
roc.test(roc11,roc19, paired=TRUE, method="delong")
roc.test(roc11,roc19, paired=TRUE, method="sensitivity", sensitivity=0.95)

#2nd Place FST 2 Over 50 vs 3rd Place FST 1 Over 50
roc.test(roc12,roc20, paired=TRUE, method="delong")
roc.test(roc12,roc20, paired=TRUE, method="sensitivity", sensitivity=0.95)




#ADAE Everyone vs 3rd Place Everyone
roc.test(roc33,roc35, paired=TRUE, method="delong")
roc.test(roc33,roc35, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST1 Men vs 3rd Place FST 1 Men
roc.test(roc5,roc21, paired=TRUE, method="delong")
roc.test(roc5,roc21, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Men vs 3rd Place FST 2 Men
roc.test(roc6,roc22, paired=TRUE, method="delong")
roc.test(roc6, roc22, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST1 Women vs 3rd Place FST 1 Women
roc.test(roc7,roc23, paired=TRUE, method="delong")
roc.test(roc7,roc23, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Women vs 3rd Place FST 2 Women
roc.test(roc8,roc24, paired=TRUE, method="delong")
roc.test(roc8,roc24, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 1 Under 50 vs 3rd Place FST 1 Under 50
roc.test(roc1,roc17, paired=TRUE, method="delong")
roc.test(roc1,roc17, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Under 50 vs 3rd Place FST 2 Under 50
roc.test(roc2,roc18, paired=TRUE, method="delong")
roc.test(roc2,roc18, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 1 Over 50 vs 3rd Place FST 1 Over 50
roc.test(roc3,roc19, paired=TRUE, method="delong")
roc.test(roc3,roc19, paired=TRUE, method="sensitivity", sensitivity=0.95)

#ADAE FST 2 Over 50 vs 3rd Place FST 2 Over 50
roc.test(roc4,roc20, paired=TRUE, method="delong")
roc.test(roc4,roc20, paired=TRUE, method="sensitivity", sensitivity=0.95)




#ADAE Everyone vs ERM Everyone
res <- roc.test(roc33,roc36, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST1 Men vs ERM FST 1 Men
res <- roc.test(roc5,roc29, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 2 Men vs ERM FST 2 Men
res <- roc.test(roc6,roc30, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST1 Women vs ERM FST 1 Women
res <- roc.test(roc7,roc31, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 2 Women vs ERM FST 2 Women
res <- roc.test(roc8,roc32, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 1 Under 50 vs ERM FST 1 Under 50
res <- roc.test(roc1,roc25, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 2 Under 50 vs ERM FST 2 Under 50
res <- roc.test(roc2,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 1 Over 50 vs ERM FST 1 Over 50
res <- roc.test(roc3,roc27, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#ADAE FST 2 Over 50 vs ERM FST 2 Over 50
res <- roc.test(roc4,roc28, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)



#2nd Place Everyone vs ERM Everyone
res <- roc.test(roc34,roc36, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST1 Men vs ERM FST 1 Men
res <- roc.test(roc13,roc29, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 2 Men vs ERM FST 2 Men
res <- roc.test(roc14,roc30, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST1 Women vs ERM FST 1 Women
res <- roc.test(roc15,roc31, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 2 Women vs ERM FST 2 Women
res <- roc.test(roc16,roc32, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 1 Under 50 vs ERM FST 1 Under 50
res <- roc.test(roc9,roc25, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 2 Under 50 vs ERM FST 2 Under 50
res <- roc.test(roc10,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 1 Over 50 vs ERM FST 1 Over 50
res <- roc.test(roc11,roc27, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#2nd Place FST 2 Over 50 vs ERM FST 2 Over 50
res <- roc.test(roc12,roc28, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)




#3rd Place Everyone vs ERM Everyone
res <- roc.test(roc35,roc36, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST1 Men vs ERM FST 1 Men
res <- roc.test(roc21,roc29, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 2 Men vs ERM FST 2 Men
res <- roc.test(roc22,roc30, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST1 Women vs ERM FST 1 Women
res <- roc.test(roc23,roc31, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 2 Women vs ERM FST 2 Women
res <- roc.test(roc24,roc32, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 1 Under 50 vs ERM FST 1 Under 50
res <- roc.test(roc17,roc25, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 2 Under 50 vs ERM FST 2 Under 50
res <- roc.test(roc18,roc26, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 1 Over 50 vs ERM FST 1 Over 50
res <- roc.test(roc19,roc27, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#3rd Place FST 2 Over 50 vs ERM FST 2 Over 50
res <- roc.test(roc20,roc28, paired=TRUE, method="delong")
res
cat(round(res[[3]][1] - res[[3]][2], digits = 3), "(", round(res[[7]][1], digits = 3),", ", round(res[[7]][2], digits = 3), ")")
round(res[[8]][1], digits=3)

#95 pct sensitivity threshold of each model
ind <- which(c(roc33$sensitivities) >= 0.95)
roc33$sensitivities[tail(ind, n=1)] #0.9501916
roc33$specificities[tail(ind, n=1)] #0.7055312
thresh_ADAE <- roc33$thresholds[tail(ind, n=1)]
thresh_ADAE
thresh_ADAE <-0.008895918

ind <- which(c(roc34$sensitivities) >= 0.95)
roc34$sensitivities[tail(ind, n=1)] #0.9501916
roc34$specificities[tail(ind, n=1)] #0.7697043
thresh_2nd_place <- roc34$thresholds[tail(ind, n=1)]
thresh_2nd_place <- 0.0032814

ind <- which(c(roc35$sensitivities) >= 0.95)
roc35$sensitivities[tail(ind, n=1)] #0.9501916
roc35$specificities[tail(ind, n=1)] #0.7860274
thresh_3rd_place <- roc35$thresholds[tail(ind, n=1)]
thresh_3rd_place <- 0.01743781

ind <- which(c(roc36$sensitivities) >= 0.95)
roc36$sensitivities[tail(ind, n=1)] #0.9501916
roc36$specificities[tail(ind, n=1)] #0.4530361
thresh_ERM <- roc36$thresholds[tail(ind, n=1)]
thresh_ERM <- 0.005994594

#thresh_avg <- (0.004566614 + 0.006825 + 0.04009964)/3
#thresh_avg #0.01716375

#Total lesions and total melanomas
identical(ADAE_Men_calib$y_true,X2nd_Place_Men_calib$y_true)
identical(ADAE_Women_calib$y_true,X2nd_Place_Women_calib$y_true)

print(NROW(which(c(ADAE_Men_calib$y_true)==1))) #63
print(NROW(which(c(ADAE_Women_calib$y_true)==1))) #32

print(NROW(which(c(ADAE_Under_50_calib$y_true)==1))) #32
print(NROW(which(c(ADAE_Over_50_calib$y_true)==1))) #63

#False Positives, Sensitivity, Specificity at 95% cutoff
label <- ifelse(ADAE_Entire_Dataset_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Entire_Dataset_calib$y_true), positive = '1') #303    FPs, Sensitivity : 0.9579, Specificity : 0.4035

label <- ifelse(X2nd_Place_Entire_Dataset_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Entire_Dataset_calib$y_true), positive = '1') #375 FPs, Sensitivity : 0.9579  Specificity : 0.2618

label <- ifelse(X3rd_Place_Entire_Dataset_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Entire_Dataset_calib$y_true), positive = '1') #457 FPs, Sensitivity : 0.9579, Specificity : 0.1004

label <- ifelse(ERM_Entire_Dataset_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Entire_Dataset_calib$y_true), positive = '1') #445 FPs, Sensitivity : 0.9579, Specificity : 0.1240








label <- ifelse(ADAE_Under_50_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Under_50_calib$y_true), positive = '1') #127 FPs, Sensitivity : 0.93750, Specificity : 0.53818 

label <- ifelse(ADAE_Over_50_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Over_50_calib$y_true), positive = '1') #176 FPs, Sensitivity : 0.9683, Specificity : 0.2446

label <- ifelse(X2nd_Place_Under_50_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Under_50_calib$y_true), positive = '1') #177 FPs,  Sensitivity : 0.90625, Specificity : 0.35636 

label <- ifelse(X2nd_Place_Over_50_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Over_50_calib$y_true), positive = '1') #198 FPs, Sensitivity : 0.9841, Specificity : 0.1502

label <- ifelse(X3rd_Place_Under_50_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Under_50_calib$y_true), positive = '1') #248 FPs, Sensitivity : 0.93750, Specificity : 0.09818

label <- ifelse(X3rd_Place_Over_50_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Over_50_calib$y_true), positive = '1')  #209 FPs, Sensitivity : 0.9683, Specificity : 0.1030

label <- ifelse(ERM_Under_50_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Under_50_calib$y_true), positive = '1') #233 FPs, Sensitivity : 0.9688, Specificity : 0.1527

label <- ifelse(ERM_Over_50_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Over_50_calib$y_true), positive = '1') #212 FPs, Sensitivity : 0.95238, Specificity : 0.09013 









label <- ifelse(ADAE_Men_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Men_calib$y_true), positive = '1') #140 FPs, Sensitivity : 0.9683 , Specificity : 0.3519

label <- ifelse(ADAE_Women_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_Women_calib$y_true), positive = '1') #163 FPs, Sensitivity : 0.93750, Specificity : 0.44178

label <- ifelse(X2nd_Place_Men_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Men_calib$y_true), positive = '1') #170 FPs, Sensitivity : 0.9524, Specificity : 0.2130

label <- ifelse(X2nd_Place_Women_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_Women_calib$y_true), positive = '1') #205 FPs, Sensitivity : 0.96875, Specificity : 0.29795

label <- ifelse(X3rd_Place_Men_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Men_calib$y_true), positive = '1') #201 FPs, Sensitivity : 0.95238, Specificity : 0.06944 

label <- ifelse(X3rd_Place_Women_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_Women_calib$y_true), positive = '1') #256 FPs, Sensitivity : 0.96875, Specificity : 0.12329

label <- ifelse(ERM_Men_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Men_calib$y_true), positive = '1') #179 FPs, Sensitivity : 0.9683, Specificity : 0.1713 

label <- ifelse(ERM_Women_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_Women_calib$y_true), positive = '1') #266 FPs, Sensitivity : 0.93750, Specificity : 0.08904




label <- ifelse(ADAE_FST_1_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_FST_1_calib$y_true), positive = '1') # 19 FPs, Sensitivity : 1.0000, Specificity : 0.4865

label <- ifelse(ADAE_FST_2_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_FST_2_calib$y_true), positive = '1') # 171 FPs, Sensitivity : 0.9423, Specificity : 0.3915 

label <- ifelse(ADAE_FST_3_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_FST_3_calib$y_true), positive = '1') # 101 FPs, Sensitivity : 0.9677, Specificity : 0.4094 

label <- ifelse(ADAE_FST_4_calib$y_pred > thresh_ADAE, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ADAE_FST_4_calib$y_true), positive = '1') # 12 FPs, Sensitivity : 1.0000, Specificity : 0.3684

label <- ifelse(X2nd_Place_FST_1_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_FST_1_calib$y_true), positive = '1') # 27 FPs, Sensitivity : 1.0000, Specificity : 0.2703 

label <- ifelse(X2nd_Place_FST_2_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_FST_2_calib$y_true), positive = '1') # 214 FPs, Sensitivity : 0.9231, Specificity : 0.2384 

label <- ifelse(X2nd_Place_FST_3_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_FST_3_calib$y_true), positive = '1') # 123 FPs, Sensitivity : 1.0000, Specificity : 0.2807

label <- ifelse(X2nd_Place_FST_4_calib$y_pred > thresh_2nd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X2nd_Place_FST_4_calib$y_true), positive = '1') # 11 FPs, Sensitivity : 1.0000, Specificity : 0.4211

label <- ifelse(X3rd_Place_FST_1_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_FST_1_calib$y_true), positive = '1') #33 FPs, Sensitivity : 0.8889, Specificity : 0.1081

label <- ifelse(X3rd_Place_FST_2_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_FST_2_calib$y_true), positive = '1') # 253 FPs, Sensitivity : 0.96154, Specificity : 0.09964

label <- ifelse(X3rd_Place_FST_3_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_FST_3_calib$y_true), positive = '1') # 154 FPs, Sensitivity : 1.00000, Specificity : 0.09942 

label <- ifelse(X3rd_Place_FST_4_calib$y_pred > thresh_3rd_place, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(X3rd_Place_FST_4_calib$y_true), positive = '1') # 17 FPs, Sensitivity : 0.66667, Specificity : 0.10526 

label <- ifelse(ERM_FST_1_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_FST_1_calib$y_true), positive = '1') #35 FPs, Sensitivity : 0.88889, Specificity : 0.05405

label <- ifelse(ERM_FST_2_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_FST_2_calib$y_true), positive = '1') #243 FPs, Sensitivity : 0.9808, Specificity : 0.1352

label <- ifelse(ERM_FST_3_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_FST_3_calib$y_true), positive = '1') #151 FPs, Sensitivity : 0.9355, Specificity : 0.1170

label <- ifelse(ERM_FST_4_calib$y_pred > thresh_ERM, 1, 0)
confusionMatrix(data = as.factor(label), reference = as.factor(ERM_FST_4_calib$y_true), positive = '1') #16 FPs, Sensitivity : 1.0000, Specificity : 0.1579 

check <- read_csv("/work/jdy/brandon/ISIC_audit/models/ADAE/subs/prove-ai_metadata/prove-ai_ground_truth.csv")
class(check)
FST1_Under_65 <- check[check$skin_type== 1  & check$age_approx > 50,]
FST1_Under_65
FST1_Over_65 <- check[check$skin_type== 1  & check$age_approx <= 50,]
FST1_Over_65
FST1 <- check[check$age_approx < 65,]
FST1


