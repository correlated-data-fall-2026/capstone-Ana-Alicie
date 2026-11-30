library(tidyverse)


nlsy <- read_csv('raw_nlsy_data.csv')


names(nlsy)

nlsy_longer <- nlsy %>%
  pivot_longer(cols = 9:82, names_to = 'vars') %>%
  separate(vars,sep="_",into=c('var','year')) %>%
  mutate(var = str_replace(var,'[0-9]{4}','')) %>% 
  pivot_wider(names_from = 'var',values_from='value')


nlsy_longer %>% head()  
