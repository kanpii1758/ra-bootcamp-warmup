library(tidyverse)
library(readxl)
student_data <-readRDS('data/original/student_data')
absence_data <- readRDS('C:/Users/kanta/OneDrive - 学校法人　関西学院/ra-assignment/data/original/absence_data.rds')

#blankの削除と型の変換
glimpse(absence_data)
absence_data <-absence_data %>% 
  select(-blank) %>% 
  drop_na() %>% 
  mutate(不登校生徒数 = as.integer(absence_data$不登校生徒数))

glimpse(absence_data)
glimpse(student_data)

student_data <- student_data %>% 
  mutate(年度 = as.integer(student_data$年度),
         生徒数 = as.integer(student_data$生徒数))
glimpse(student_data)

#ist内の各dfにyear変数を追加し、1つのdfにまとめてパネルデータ化
absence_list[1]
test_data <- read_excel(absence_list[1])
glimpse(test_data)

glimpse(absence_data)
# 空のリストを作成
absence_data_list <- list()

# 各ファイルを順番に読み込み
for(i in 1:length(absence_list)) {
  file_path <- absence_list[i]  # ファイルパスを明示的に取得
  year <- str_extract(basename(file_path), "\\d{4}")
  
  absence_data_list[[i]] <- read_excel(file_path) %>%
    select(-blank) %>%
    drop_na() %>%
    mutate(year = as.integer(year),
           不登校生徒数 = as.integer(不登校生徒数))
}

# リストを1つのデータフレームに結合
absence_data <- bind_rows(absence_data_list)
glimpse(absence_data)
glimpse(student_data)
#データの連結
combined_data <- student_data %>% 
  left_join(absence_data,by = c("都道府県","年度" = 'year'))
glimpse(combined_data)

#年度別・都道府県別に不登校者数の割合を計算
final_data <- combined_data %>% 
  mutate(不登校率 = 不登校生徒数/生徒数)
glimpse(final_data)
saveRDS(final_data,'data/original/final_data.rds')

