library(tidyverse)
library(readxl)

#全excelファイルのパスとデータをリスト化
absence_list <-list.files("ra-assignment/不登校生徒数/",pattern = "*.xlsx",full.names = T)
student_data <- read_excel('ra-assignment/生徒数/生徒数.xlsx')
absence_data <- map_dfr(absence_list,read_excel)

#rds形式で保存
saveRDS(student_data,'data/original/student_data.rds')
saveRDS(absence_data,'data/original/absence_data.rds')

 