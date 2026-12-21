# La grippe aux urgences en France (Santé publique France, Odissé)
library(readr)
library(dplyr)
library(ggplot2)

grippe <- read_csv(file.choose())   # choisir le fichier CSV téléchargé sur Odissé

grippe <- grippe %>%
  rename(
    date     = `1er jour de la semaine`,
    semaine  = Semaine,
    region   = Région,
    age      = `Classe d'âge`,
    urgences = `Taux de passages aux urgences pour grippe`,
    hospit   = `Taux d'hospitalisations après passages aux urgences pour grippe`,
    sos      = `Taux d'actes médicaux SOS médecins pour grippe`
  )

# 1. Évolution en Île-de-France (tous âges)
idf <- grippe %>% filter(region == "Île-de-France", age == "Tous âges")

ggplot(idf, aes(date, urgences)) +
  geom_line() +
  labs(title = "Grippe aux urgences en Île-de-France (tous âges)",
       x = NULL, y = "Taux de passages aux urgences")
ggsave("evolution_idf.png", width = 10, height = 6)

# 2. Pic de chaque saison (juillet à juin)
pics <- idf %>%
  mutate(saison = ifelse(as.integer(format(date, "%m")) >= 7,
                         as.integer(format(date, "%Y")),
                         as.integer(format(date, "%Y")) - 1)) %>%
  group_by(saison) %>%
  slice_max(urgences, n = 1, with_ties = FALSE) %>%
  select(saison, date, urgences)
print(pics)

# 3. Pic par région, saison 2025-2026
saison <- grippe %>%
  filter(age == "Tous âges", date >= "2025-07-01", date < "2026-07-01") %>%
  group_by(region) %>%
  slice_max(urgences, n = 1, with_ties = FALSE) %>%
  select(region, date, urgences)

ggplot(saison, aes(urgences, reorder(region, urgences))) +
  geom_col() +
  labs(title = "Pic de la grippe aux urgences par région (2025-2026)",
       x = "Taux de passages aux urgences", y = NULL)
ggsave("pic_regions.png", width = 10, height = 6)

# 4. Date du pic par région
ggplot(saison, aes(date, reorder(region, date))) +
  geom_point(size = 3) +
  labs(title = "Date du pic de la grippe par région (2025-2026)",
       x = NULL, y = NULL)
ggsave("date_pic.png", width = 10, height = 6)

# 5. Pic par classe d'âge en Île-de-France
ages <- grippe %>%
  filter(region == "Île-de-France", date >= "2025-07-01", date < "2026-07-01",
         !age %in% c("Tous âges", "00-14 ans")) %>%
  group_by(age) %>%
  summarise(pic = max(urgences, na.rm = TRUE))

ggplot(ages, aes(age, pic)) +
  geom_col() +
  labs(title = "Pic de la grippe aux urgences par âge, Île-de-France (2025-2026)",
       x = NULL, y = "Taux de passages aux urgences")
ggsave("ages_idf.png", width = 10, height = 6)
