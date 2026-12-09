library(tidyverse)


nlsy <- read_csv('raw_nlsy_data.csv')


names(nlsy)

nlsy_longer <- nlsy %>%
  pivot_longer(cols = 9:82, names_to = 'vars') %>%
  separate(vars,sep="_",into=c('var','year')) %>%
  mutate(var = str_replace(var,'[0-9]{4}','')) %>% 
  pivot_wider(names_from = 'var',values_from='value') %>%
  mutate(year = as.numeric(year)) %>%
  mutate(age = year - CYRB_XRND) %>%
  mutate(MATHZ = if_else(MATHZ == 0, NA, MATHZ)) %>%
  mutate(RECOGZ = if_else(RECOGZ == 0, NA, RECOGZ)) %>%
  mutate(COMPZ = if_else(COMPZ == 0, NA, COMPZ)) %>%
  mutate(PPVTZ = if_else(PPVTZ == 0, NA, PPVTZ))

nlsy_longer <- nlsy_longer %>%
  mutate(PST0002_XRND = if_else(PST0002_XRND < 18, NA, PST0002_XRND),
         GA_cat = factor(if_else(PST0002_XRND < 37, "Preterm", "At term"),
                         levels = c("At term", "Preterm")))

nlsy_longer <- nlsy_longer %>%
  mutate(sex = factor(if_else(CSEX_XRND ==1, "Male", "Female"),
                      levels = c("Male", "Female")))


view(nlsy_longer)
