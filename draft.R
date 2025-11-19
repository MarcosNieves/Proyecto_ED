library(tidyverse)

df_raw <- data.frame(read.csv("FAOSTAT_data_raw.csv")) #lectura de los datos brutos


df_raw |>  summarise(across(everything(), n_distinct)) |> 
  pivot_longer(everything(), names_to = "columna", values_to = "valores") |>
  arrange(valores)  # detectamos variables redundantes (un mismo valor para todos los registros o duplicada con otra variable)



df_draft <-  df_raw |> filter(Unidad != "UML/persona/día") |>  #excluimos los datos en moneda local 
  rename(Area = Área) |> #sacamos tilde para evitar inconvenientes futuros
  select(Area,Producto,Valor) |>  #excluimos variables redundantes
  mutate(Producto = gsub(",.*", "", Producto)) |>  #recortamos el exceso de detalle
  mutate(Producto = gsub(" ", "_", Producto)) |>  # sustituimos espacios por _ para un mayor comodidad posterior
  pivot_wider(names_from = Producto, values_from = Valor)


write.csv(df_draft, file = "FAOSTAT_data_draft.csv") # import de los datos un poco mas limpios

