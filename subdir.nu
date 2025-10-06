# cf. https://www.nushell.sh/book/how_nushell_code_gets_run.html#the-nushell-repl

# NE FONCTIONNE PAS !!!
# cd test
# source foo.nu

# NE FONCTIONNE PAS !!
# cd test; source foo.nu

# Au moment où le fichier est parsé, on n'est pas dans le bon dossier
# Donc le fichier foo.nu n'est pas trouvé ! 

# NE FONCTIONNE PAS !!
# my_path n'est pas une constante
# let my_path = "test"
# source $"($my_path)/foo.nu"

# my_path est une constante, ça marche !
const my_path = "test"
source $"($my_path)/foo.nu"