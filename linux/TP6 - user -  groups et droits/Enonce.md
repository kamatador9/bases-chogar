#### Exercice 1 : Droits sur Linux
Dans les systèmes d'exploitation dérives d'Unix, le codage des droits se fait sur 9 bits groupes par 3 bits. Ces droits sont codes en un entier. 
Pour ce faire, on convient de la correspondance : ```r = 4, w = 2 et x = 1```
Ainsi, les droits ```rw-```, correspondent à l'entier **(r=)4+(w=)2=6**. Donc ```rw-rw-rw-``` correspond à l'entier **666**.

 1. A quels droits correspondent les entiers 751; 521; 214 et 150 ?
 2. Par quels entiers sont codes les droits ```rw-r--r--``` et ```rwxr-xr-x``` ?

#### Exercice 2 : utilisateurs et groupes: Espace de travail pour 4 utilisateurs
Définir le lot de commandes à exécuter pour créer ***4 utilisateurs*** en suivant les règles suivantes:
- Création de 2 groupes **(group1 et group2)**.
- Les premier et deuxième utilisateurs **(u1 et u2)** sont membres du premier groupe.
- Les troisième et quatrième utilisateurs **(u3 et u4)** sont membres du second groupe.
- Le deuxième utilisateur ***est aussi membre du second groupe***.
- Le quatrième utilisateur ***est aussi membre du premier groupe***.
- Outre leur répertoire de travail, les utilisateurs ont accès à un répertoire commun **/home/groupe1** 
    et/ou **/home/groupe2** suivant leur groupe. Dans ce répertoire, ils peuvent écrire, créer des fichiers 
    ***mais ne peuvent pas effacer les fichiers***.

  Questions : 
  1. Détaillez les étapes de création des groupes, des utilisateurs et des répertoires en indiquant quels fichiers vous utilisez et quelles commandes vous utilisez sur ces fichiers.
  2. Modifiez les profils des utilisateurs pour qu’au login, le répertoire d’accueil sur lequel il souhaite travailler lui soit demandé (s’il entre **U**, il sera sous son répertoire, s’il entre **G**, il sera sous le répertoire de son groupe).
  3. Parmi ces 3 valeurs: **066, 067, 077**, quel umask positionneriez vous? 
      Expliquez pour chaque valeur quelles sont les conséquences de ce choix.
