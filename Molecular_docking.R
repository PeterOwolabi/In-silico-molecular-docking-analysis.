# 1. Install the structural biology package if you haven't already
if(!require(bio3d)) install.packages("bio3d")

# 2. Create the project directories automatically
dirs <- c("data/raw_proteins", "data/clean_proteins", "data/ligands", "config", "scripts", "results/outputs")
sapply(dirs, dir.create, recursive = TRUE, showWarnings = FALSE)

print("Project folder structure successfully created from scratch!")

# Convert cleaned protein to PDBQT format via OpenBabel inside R
system2("obabel", args = c("-ipdb", "data/clean_proteins/inhA_clean.pdb", "-opdbqt", "-O", "data/clean_proteins/inhA_clean.pdbqt", "-xh"))

