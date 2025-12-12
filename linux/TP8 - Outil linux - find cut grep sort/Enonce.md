#### Exercice 1: find (30 min)

[Voici](https://www.ionos.fr/digitalguide/serveur/configuration/commande-find-sous-linux/) un lien utile

##### Prerequis
Le répertoire **chapitre5** devra etre créé par vos soins tel que son arborescence ressemble à ceci:

```
chapitre5
chapitre5/fic2
chapitre5/rep2
chapitre5/docperso
chapitre5/docperso/fica
chapitre5/docperso/ficc
chapitre5/docperso/ficd
chapitre5/docperso/ficb
chapitre5/fic1
chapitre5/rep1
chapitre5/rep1/secret
```
Commande de création de l'arborescence:
    
```bash
mkdir -p chapitre5/{rep{1,2},docperso} && touch chapitre5/docperso/fic{a,b,c,d} chapitre5/rep1/secret chapitre5/fic{1,2}
```

Questions : 
1. Connectez-vous sur une console

2. Allez dans votre répertoire personnel et affichez la liste de tous les fichiers présents dans votre arborescence.
    ###### → Indice: Indiquez le chemin de recherche relatif à la commande **find**.

3. Affichez la liste de tous les fichiers présents dans les répertoires ```/bin``` et ```/lib```.
    ###### Indices: Indiquez plusieurs chemins de recherche à la commande **find**.

4. Listez les fichiers de votre sous-répertoire ***chapitre5*** en n’affichant que les noms des répertoires. Puis procédez de même en n’affichant que les noms des fichiers ordinaires.
    ###### → Indice: Utilisez l’expression de sélection **-type** de la commande **find**.
 
5. Allez dans le sous-répertoire ***chapitre5*** et affichez tous les noms de fichiers commençant par la chaîne **fic** présents dans l’arborescence.
    ###### → Indice: Utilisez l’expression de sélection **-name** de la commande **find** avec des caractères génériques ; pour cela, utilisez des caractères de citation pour supprimer l’interprétation du shell.

6. Recherchez, dans toute l’arborescence du système, tous les fichiers ayant une taille supérieure à dix mégaoctets ou ayant les droits d’accès **4755**. Y a-t-il des messages d’erreur ? Si oui, pourquoi ? Supprimez les messages d’erreur éventuels avec une redirection.
    ###### → Indice: Utilisez conjointement les expressions de sélection **-size** et **-perm** de la commande **find**.

7. Affichez le format de chaque fichier dont le nom commence par la lettre **p** dans l’arborescence du répertoire **/etc**. Supprimez les messages d’erreur éventuels avec une redirection.
    ###### → Indice: Utilisez l’action **-exec** de la commande **find** avec la commande **file**

8. Recherchez de nouveau dans votre sous-répertoire ***chapitre5*** tous les noms de fichiers commençant par la chaîne **fic** présents dans l’arborescence, et supprimez les fichiers dont le nom contient un chiffre.
    ###### → Indice: Utilisez l’action ***-ok*** de la commande **find** avec la commande **rm**.



#### Exercice 2: grep cut et sort (45 min)

1. Affichez le PID des processus bash actuellement lancés sur le système.
    ###### → Indice: Filtrez la sortie de la commande **ps** avec la commande **grep**.

2. Affichez toutes les lignes du fichier ***/etc/services*** contenant la chaîne de caractères **http**.
    ###### → Indice: Utilisez la commande grep avec le fichier /etc/services en argument

3. Filtrez de nouveau le fichier ***/etc/services*** avec cette fois la chaîne de caractère **http** en tant que mot.
    ###### → Indice: Utilisez l’option **-w** de la commande **grep**

4. Affichez les lignes du fichier ***/etc/passwd*** ne contenant pas la chaîne de caractère **home**.
    ###### → Indice: Utilisez l’option **-v** de la commande **grep**

5. Combien de lignes du fichier ***/etc/passwd*** contiennent la chaîne de caractère **sbin** ?
    ###### → Indice: Utilisez l’option **-c** de la commande **grep**

6. Quels fichiers du répertoire /***etc*** contiennent la chaîne de caractère **tux** ?
    Supprimez les messages d’erreur éventuels avec une redirection.
    ###### → Indice: Utilisez l’option **-r** de la commande **grep**

7. À quels numéros de lignes trouve-t-on la chaîne de caractère **tux** dans les fichiers précédents ?
Supprimez les messages d’erreurs éventuels avec une redirection.
    ###### → Indice: Utilisez l’option **-n** de la commande **grep**

8. Affichez toutes les lignes du fichier ***/etc/services*** contenant la chaîne de caractère **iana**, quelle que soit la casse des caractères (majuscules/minuscules).
    ###### → Indice: Utilisez l’option -i de la commande grep

9. Affichez le premier et le troisième champ du fichier ***/etc/group*** (nom du groupe et GID correspondant).

10. Affichez une liste détaillée des fichiers présents dans le répertoire ***/etc***. Puis ne conservez plus que les informations suivantes :
    - droits du fichier
    - taille du fichier
    - nom du fichier.

11. Triez le fichier ***/etc/passwd*** alphabétiquement suivant le nom de connexion (login) de chaque utilisateur.

12. Triez le fichier ***/etc/passwd*** alphabétiquement suivant le nom complet de chaque utilisateur.
    ###### → Indice: Triez le cinquième champ du fichier avec le caractère **":"** comme séparateur de champs

13. Triez le fichier ***/etc/passwd*** numériquement suivant l’UID de chaque utilisateur.
    ###### → Indice: Triez le troisième champ du fichier avec **(-k3**) le caractère **":"** comme séparateur de champs (**-t**) et utilisez l’option **-n** de sort.

14. Affichez une liste détaillée des fichiers présents dans le répertoire ***/etc***. Puis triez les fichiers du plus grand au plus petit.
    ###### → Indice: Utilisez la commande **sort** dans un tube en lui spécifiant la colonne et le type de tri.