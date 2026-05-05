age_group<-c("15-19","20-24","25-29","30-34","35-39","40-44","45-49")

no_of_women_000<-c(16,16.4,15.8,15.2,14.8,15,14.5)

total_births<-c(260,2244,1894,1320,916,280,145)

ASFR<-total_births/no_of_women_000

GFR<-sum(total_births)/sum(no_of_women_000)

TFR<-5*sum(ASFR/1000)

prop_of_female_births<-0.462

GRR<-TFR*prop_of_female_births

pi_x<-c(120,180,150,200,220,230,250)

survival_rate<-1-(pi_x/1000)

NRR<-5*sum((ASFR/1000)*prop_of_female_births*survival_rate)

print(data.frame(Age_Group=age_group,ASFR_per_1000=ASFR))

cat("\nGeneral Fertility Rate (GFR):",GFR,"per 1000 women\n")
cat("\nTotal Fertility Rate (TFR):",TFR,"per woman\n")
cat("\nGross Reproduction Rate (GRR):",GRR,"per woman\n")
cat("\nNet Reproduction Rate (NRR):",NRR,"per woman\n")