data_mb <- quantiseq_output |>
  filter(cancer_group == "Medulloblastoma")

kruskal.test(data_mb$fraction, data_mb$molecular_subtype)

ggplot(data_mb, aes(x = molecular_subtype, y = fraction, fill = molecular_subtype)) +
  geom_violin() 

ggplot(data_mb, aes(x = molecular_subtype, y = fraction, fill = molecular_subtype)) +
  geom_violin() +
  ylim(0.01, 1)
