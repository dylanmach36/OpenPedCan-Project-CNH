quantiseq_output <- readRDS("OpenPedCan-Project-CNH/analyses/immune-deconv/results/quantiseq_output.rds")

data_mb <- quantiseq_output |>
  filter(cancer_group == "Medulloblastoma")

jpeg(filename = "OpenPedCan-Project-CNH/analyses/immune-deconv/ImmuneCellDistrAcrossMedulloblastomaTypes.jpg", res = 300, width = 2000, height = 2000)
ggplot(data_mb, aes(fill=cell_type, y=fraction, x=molecular_subtype)) + 
  geom_bar(position = "dodge", stat="summary", fun = "mean") + 
  labs(x = "Medulloblastoma Type", y = "QuanTIseq Fraction", fill = "Immune Cell Type")
dev.off()


data_mb2 <- data_mb |>
  filter(cell_type != "uncharacterized cell")

jpeg(filename = "OpenPedCan-Project-CNH/analyses/immune-deconv/ImmuneCellDistrAcrossMedulloblastomaTypesWithoutUnchar.jpg", res = 300, width = 2000, height = 2000)
ggplot(data_mb2, aes(fill=cell_type, y=fraction, x=molecular_subtype)) + 
  geom_bar(position = "dodge", stat="summary", fun = "mean") + 
  labs(x = "Medulloblastoma Type", y = "QuanTIseq Fraction", fill = "Immune Cell Type")
dev.off()

