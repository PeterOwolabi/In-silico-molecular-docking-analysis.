# 1. Install the structural biology package if you haven't already
if(!require(bio3d)) install.packages("bio3d")
unlink("c:/Users/PETER/AppData/Local/R/win-library/4.4/00LOCK", recursive = TRUE)
install.packages("bio3d")

# 2. Create the project directories automatically
dirs <- c("data/raw_proteins", "data/clean_proteins", "data/ligands", "config", "scripts", "results/outputs")
sapply(dirs, dir.create, recursive = TRUE, showWarnings = FALSE)

print("Project folder structure successfully created from scratch!")

# Convert cleaned protein to PDBQT format via OpenBabel inside R
system2("obabel", args = c("-ipdb", "data/clean_proteins/inhA_clean.pdb", "-opdbqt", "-O", "data/clean_proteins/inhA_clean.pdbqt", "-xh"))


library(bio3d)

# Download the raw structure from the Protein Data Bank
pdb_raw <- read.pdb("1zid")

# Strip out water and background crystallization molecules, retaining only the protein
pdb_clean <- trim.pdb(pdb_raw, "protein")

# Save the polished protein structure file
write.pdb(pdb_clean, file = "data/clean_proteins/inhA_clean.pdb")

print("InhA protein downloaded and cleaned successfully!")

# Create a .gitignore file to exclude heavy files
git_ignore_lines <- c(
  "data/raw_proteins/",
  "data/clean_proteins/*.pdb",
  "results/outputs/*.pdbqt"
)
writeLines(git_ignore_lines, ".gitignore")
print(".gitignore file configured!")

# Stage, commit, and push your repository architecture
system2("git", args = c("add", "config/", ".gitignore"))
system2("git", args = c("commit", "-m", "\"Initialize Mtb InhA docking repository architecture from scratch\""))
system2("git", args = c("push", "origin", "main"))

system2("git", args = c("config", "--global", "user.email", "\"opeterayo246@gmail.com\""))
system2("git", args = c("config", "--global", "user.name", "\"PeterOwolabi\""))

list.files("data/ligands")

# Convert the clean protein structure to PDBQT format adding missing hydrogens
system2("obabel", args = c("-ipdb", "data/clean_proteins/inhA_clean.pdb", 
                           "-opdbqt", "-O", "data/clean_proteins/inhA_clean.pdbqt", 
                           "-xh"))

# List your newly moved SDF ligand files
sdf_files <- list.files("data/ligands", pattern = "\\.sdf$", full.names = TRUE)

# Loop to convert each ligand automatically
for (file in sdf_files) {
  base_name <- tools::file_path_sans_ext(basename(file))
  output_pdbqt <- paste0("data/ligands/", base_name, ".pdbqt")
  
  print(paste("Converting:", base_name))
  
  # Run OpenBabel format conversion with 3D pH 7.4 protonation charges
  system2("obabel", args = c("-isdf", file, "-opdbqt", "-O", output_pdbqt, "-p", "7.4"))
}

print("--- Receptor File Check ---")
list.files("data/clean_proteins", pattern = "\\.pdbqt$")

print("--- Ligands Files Check ---")
list.files("data/ligands", pattern = "\\.pdbqt$")

system2("obabel", args = c("-ipdb", "data/clean_proteins/inhA_clean.pdb", 
                           "-opdbqt", "-O", "data/clean_proteins/inhA_clean.pdbqt", 
                           "-xh"))

sdf_files <- list.files("data/ligands", pattern = "\\.sdf$", full.names = TRUE)

for (file in sdf_files) {
  base_name <- tools::file_path_sans_ext(basename(file))
  output_pdbqt <- paste0("data/ligands/", base_name, ".pdbqt")
  
  print(paste("Converting:", base_name))
  
  # Changed "-o" to "-O" below to fix the save error
  system2("obabel", args = c("-isdf", file, "-opdbqt", "-O", output_pdbqt, "-p", "7.4"))
}

print("--- Receptor File Check ---")
print(list.files("data/clean_proteins", pattern = "\\.pdbqt$"))

print("--- Ligands Files Check ---")
print(list.files("data/ligands", pattern = "\\.pdbqt$"))

# 1. Install the native R OpenBabel converter library
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("ChemmineOB")
library(ChemmineOB)

sdf_files <- list.files("data/ligands", pattern = "\\.sdf$", full.names = TRUE)

for (file in sdf_files) {
  base_name <- tools::file_path_sans_ext(basename(file))
  output_pdbqt <- paste0("data/ligands/", base_name, ".pdbqt")
  
  print(paste("Converting ligand:", base_name))
  
  # 1. Convert format and capture the string output in memory
  pdbqt_string <- convertFormat(from = "sdf", to = "pdbqt", source = file)
  
  # 2. Write the text string directly to your .pdbqt file
  writeLines(pdbqt_string, output_pdbqt)
}

# Verify that the files were created
print("--- Check Generated Ligand Files ---")
list.files("data/ligands", pattern = "\\.pdbqt$")

# Convert the protein target
protein_string <- convertFormat(from = "pdb", to = "pdbqt", source = "data/clean_proteins/inhA_clean.pdb")
writeLines(protein_string, "data/clean_proteins/inhA_clean.pdbqt")

print("--- Check Protein File ---")
list.files("data/clean_proteins", pattern = "\\.pdbqt$")

# 1. Gather all your prepared .pdbqt ligand files
ligand_files <- list.files("data/ligands", pattern = "\\.pdbqt$", full.names = TRUE)

print(paste("Found", length(ligand_files), "ligands ready for simulation."))

# 2. Execute the docking loop
for (ligand in ligand_files) {
  ligand_name <- tools::file_path_sans_ext(basename(ligand))
  output_complex <- paste0("results/outputs/", ligand_name, "_docked.pdbqt")
  log_file       <- paste0("results/outputs/", ligand_name, "_log.txt")
  
  print(paste("🚀 Simulating receptor docking for:", ligand_name))
  
  # Call AutoDock Vina from R using system commands
  system2(
    command = "vina",
    args = c(
      "--receptor", "data/clean_proteins/inhA_clean.pdbqt",
      "--ligand", ligand,
      "--config", "config/grid_box.txt",
      "--out", output_complex,
      "--log", log_file
    )
  )
}

print("🎉 Molecular docking simulations successfully concluded!")

# 1. Add your specific R script file
system2("git", args = c("add", "Molecular_docking.R"))

# 2. Add your active site config files
system2("git", args = c("add", "config/"))

# Commit your progress
system2("git", args = c("commit", "-m", "\"Add core R script for Mtb InhA molecular docking batch simulation\""))

# Push to your GitHub account
system2("git", args = c("push", "origin", "main"))

list.files("results/outputs")

system2("vina", args = "--help")

