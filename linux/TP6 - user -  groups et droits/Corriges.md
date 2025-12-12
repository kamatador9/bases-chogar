#### Exo 1 : Droits sur Linux
Dans les systèmes d'exploitation dérives d'Unix, le codage des droits se fait sur 9 bits groupes par 3 bits. Ces droits sont codes en un entier. 
Pour ce faire, on convient de la correspondance : r = 4; w = 2 et x = 1.
Ainsi, les droits rw-, correspondent à l'entier (r=)4+(w=)2=6. Donc rw-rw-rw- correspond à l'entier 666.

 1. A quels droits correspondent les entiers 751; 521; 214 et 150 ?
   - 751 : rwxr-x--x
   - 521 : r-x-x---x
   - 214 : -w---xr--
   - 150 : --xr-x000
   
 2. Par quels entiers sont codes les droits rw-r--r-- et rwxr-xr-x ?
   - rw-r--r-- : 644
   - rwxr-xr-x : 755

#### Exercice 2 : users et groups  : Espace de travail pour 4 users
sources : https://www.clicours.com/exercice-linux-corrige-gestion-des-utilisateurs-et-de-groupes-affectation-des-droits-dacces/

Question 1 : 
1. Création de 2 groupes
    ```bash
    groupadd group1
    groupadd group2
    cat /etc/group
    ```    

2. Création des 4 utilisateurs avec création de leurs répertoires home

    ```bash
    useradd -m u1
    useradd -m u2
    useradd -m u3
    useradd -m u4
    cat /etc/passwd
    ls -l /home
    ```

3. Placement des utilisateurs dans leurs groupes
    ```bash
    usermod -G group1 u1
    usermod -G group1,group2 u2
    usermod -G group2 u3
    usermod -G group1,group2 u4
    cat /etc/group
    ```

4. Création des répertoires communs
    ```bash

    mkdir /home/group1
    mkdir /home/group2
    ```
5. Mise en place des permissions pour permettre aux utilisateurs d’écrire dans le répertoire de leur groupe
    ```bash
    chgrp group1 /home/group1
    chgrp group2 /home/group2
    ```

5. Mise en place de la permission pour protéger de l’effacement tout en autorisant l’écriture:
    ```bash

    chmod g+s /home/group1  # On positionne setgid au groupe 1
    chmod +t /home/group1/  # On positionne le sticky bit  
    chmod g+s /home/group2  # On positionne setgid au groupe 2
    chmod +t /home/group2/  # On positionne le sticky bit  
    ```
Pour tout ce qui est **setuid, guid et sticky bit**, confer ce [lien](http://www.linux-france.org/article/sys/fichiers/fichiers-3.html)

6. Activation d’un utilisateur
    ```bash
    passwd u1
    cat/etc/shadow
    ```

Question 2: Modification du profile
    il faudra rajouter le contenu du script **edit_home.sh** (donné avec la correction) dans le fichier **/etc/profile** du serveur
    En effet, ce fichier est chargé à chaque fois qu'un utilisateur se connecte afin de charger son envirronnemet de travail
    dans le shell
  
Question 3: Choix de la valeur du umask
Les valeurs conseillées sont:
– 066 pour échanger facilement des fichiers avec l’ensemble des utilisateurs
– 067 pour échanger des fichiers seulement avec les membres des groupes dont on est membre,
– 077 pour travailler seul.

« Les valeurs 066 et 067 offrent le meilleur compromis entre la sécurité et la souplesse. 
Elles permettent le parcours des répertoires sans en autoriser l’examen avec la commande « ls » tout en autorisant l’accès 
à des répertoires fils dont les droits seront plus permissifs, utilisés pour échanger des fichiers… » dans « Unix utilisation 
administration système et réseau » par Christian Pellisier.
Dans notre exemple, on choisit plutôt la valeur 067.
