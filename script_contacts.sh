#!/bin/bash

# ==============================================================================
# Script : script_contacts.sh

# Vérification du nombre d'arguments
if [ "$#" -ne 1 ]; then
    echo "Erreur : Nombre d'arguments incorrect." >&2
    echo "Usage : $0 <fichier_contacts>" >&2
    exit 1
fi

FICHIER="$1"

# Vérification de l'existence du fichier
if [ ! -f "$FICHIER" ]; then
    echo "Erreur : Le fichier '$FICHIER' n'existe pas ou n'est pas un fichier régulier." >&2
    exit 1
fi

# --- 2. Définition des Expressions Régulières Étendues (ERE) ---

# Nom : Lettres (y compris accentuées), espaces, traits d'union, apostrophes
REG_NOM="^[a-zA-ZÀ-ÿ  '-]+$"

# Email : Format syntaxique standard simple (texte@texte.domaine)
REG_EMAIL="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"

# Téléphone : 10 chiffres, acceptant des espaces optionnels entre les paires (ex: 01 23 45 67 89)
REG_TEL="^0[1-9]([ ]?[0-9]{2}){4}$"

# Ville : Lettres (y compris accentuées), espaces et traits d'union uniquement
REG_VILLE="^[a-zA-ZÀ-ÿ -]+$"

# --- 3. Initialisation des compteurs ---
TOTAL=0
VALIDES=0
REJETES=0
NUM_LIGNE=0

# --- 4. Lecture et validation du fichier ligne par ligne ---

# Utilisation de IFS=',' pour découper automatiquement le format CSV
while IFS=',' read -r nom email tel ville || [ -n "$nom" ]; do
    ((NUM_LIGNE++))

    # Suppression des caractères de retour chariot potentiels (fichiers Windows/DOS)
    ville=$(echo "$ville" | tr -d '\r')

    # Ignorer la ligne d'en-tête "Nom,Email..."
    if [ "$NUM_LIGNE" -eq 1 ] && [ "$nom" = "Nom" ]; then
        continue
    fi

    # Robustesse : Gestion d'une ligne vide ou contenant uniquement des espaces
    if [ -z "$nom" ] && [ -z "$email" ] && [ -z "$tel" ] && [ -z "$ville" ]; then
        echo "[Ligne $NUM_LIGNE] Rejetée : Ligne vide" >&2
        ((REJETES++))
        ((TOTAL++))
        continue
    fi

    ((TOTAL++))
    RAISON=""

    # Validation individuelle de chaque champ
    if [[ ! "$nom" =~ $REG_NOM ]]; then
        RAISON="Nom invalide ('$nom')"
    elif [[ ! "$email" =~ $REG_EMAIL ]]; then
        RAISON="Email invalide ('$email')"
    elif [[ ! "$tel" =~ $REG_TEL ]]; then
        RAISON="Téléphone invalide ('$tel')"
    elif [[ ! "$ville" =~ $REG_VILLE ]]; then
        RAISON="Ville invalide ('$ville')"
    fi

    # Traitement du résultat de la validation
    if [ -n "$RAISON" ]; then
        echo "[Ligne $NUM_LIGNE] Rejetée : $RAISON" >&2
        ((REJETES++))
    else
        ((VALIDES++))
    fi

done < "$FICHIER"

# --- 5. Affichage du récapitulatif ---
echo "========================================"
echo "Rapport de validation pour : $FICHIER"
echo "========================================"
echo "Nombre total de lignes traitées : $TOTAL"
echo "Nombre de lignes valides        : $VALIDES"
echo "Nombre de lignes rejetées      : $REJETES"
echo "========================================"
