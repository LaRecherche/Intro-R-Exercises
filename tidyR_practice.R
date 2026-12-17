library("tidyverse")


# LEARN PIVOT_LONGER, PIVOT_WIDER, SEPARATE, & UNITE 

view(table1)
view(table2)
view(table3)
# 1999 and 2000 are VALUES, not column names, so to fix this, we can covert a wide table into a long table 
# names_to is where you move the columns to, and values_to is where you move the valyes to 
# pivot_longer function: 
tidy4a <- table4a %>% 
  pivot_longer(c("1999", "2000"), names_to= "year", values_to = "cases")
tidy4b <- table4b %>% 
  pivot_longer(c("1999", "2000"), names_to = "year", values_to = "population")
tidy_4a_4b <- right_join(tidy4a, tidy4b) # because you're just joining them together, it doesn't matter 
# whether you do left join or right join or whatever 
print(tidy_4a_4b)
table2 %>% 
  pivot_wider(names_from = "type", values_from = "count") # ask about when to put the arguments in quotation marks, 
# because this works both with and without them 
table3 %>% 
  separate(rate, into = c("cases", "population"), sep = "/") # when we do this, though, the values are strings, not numeric 
# This can cause errors, so we need to change it --> add the argument "convert = T", and R will know which class to convert to 
table3 %>% 
  separate(rate, into = c("cases", "population"), sep = "/", convert = T)
table3 %>% 
  separate(rate, into = c("cases", "population"), sep = 2) # <- separates by the index (so 2 means after the second element) 
table5 %>% 
  unite(new_column_name_here, "century", "year") # <- produces values in the new column like 19_99, 20_00. To fix: add sep argument.
table5 %>% 
  unite(new_column_fixed, "century", "year", sep = "") 


# MISSING VALUES 

# We can make implicit values explicit using pivot_wider:
stocks %>% 
  pivot_wider(names_from = "year", values_from = "return") # <- in console, all missing values are marked as red "NA" 

# Can also use the complete() function: 
stocks %>% 
  complete(year, qtr) # <- here I HAVE to NOT USE quotation marks (line 20 and line 43 confusion) 

# drop_na() removes all NAs 
stocks %>% 
  complete(year, qtr) %>% 
  drop_na()

# fill_na() fills the values based on the most recent non-NA value in that column (note that it goes by column 
# because clean data frames should give its variable its own row) 
# Note that fill_na() fills the valeus top to bottom, but by adding direction = "up", it will go bottom to top 

# to replace an NA with a specific value, you can use replace_na() 
stocks %>% 
  complete(year, qtr) %>% 
  replace_na(list(return = 0)) # every missing value in the column will be replaced with 0 


