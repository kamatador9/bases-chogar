#### Exercice 1
1. Vérifier si le paquet **apache** (**httpd** sous redhat et dérivés) est installé
    ```bash
    yum list installed | grep httpd
    rpm -qa | grep httpd
    ```    

2. supprimer le s'il est déja installé
    ```bash
    yum remove httpd
    ```    
    
3. Quelle option permets de ne pas confirmer le processus d'installation manuellement ? 
    l'option **-y**, valide aussi lors de l'installation
    Exemple: ```yum remove -y httpd```


4. Rechercher  toutes les versions de httpd disponbles
    ```bash
    yum search httpd --showduplicate
    ```    

5. Installer une version antérieure au choix
    ```bash
    yum install -y httpd-2.4.46-10.fc34.x86_64 
    ```    

6. updader le paquet vers la version la plus à jour
    ```bash
    yum update httpd
    ```

7. De quel dépot provient le paquet httpd ?
    ```bash
    yum info httpd
    ```    

8. Le système est -il à jour ?
    ```bash
    yum check-update
    ```    

9. Mettre à jour le système si besoin
    ```bash
    yum update -y
    ```

10. Quel est le chemin absolu de la commande httpd sur votre système de fichier ?
    ```bash
    which httpd : /usr/sbin/httpd
    ```    

11. De quel paquet provient le fichier **/usr/sbin/httpd** ?
    ```bash
    rpm -qf /usr/sbin/httpd
    ```    

12. Déplacer le fichier **/usr/sbin/httpd** dans votre répertoire personnel de travail et tenter de démarrer **apache**
    ```bash
    mv /usr/sbin/httpd ~
    sudo systemctl start httpd
    ```

13. Le serveur démarre t-il ?
    **NON**

14. Tenter de résoudre le problème en réinstallant le paquet httpd sans utiliser l'option remove de yum.
    ```bash    
    yum reinstall httpd -y
    ```    

15. Le fichier /usr/sbin/httpd est - il de nouveau disponibles ?
    **Oui**

16. A l'aide de la commande **rpm**, afficher la liste des fichiers fournis par le paquet httpd
    ```bash    
    rpm -ql httpd
    ```    

17. Vérifier si la commande **repoquery** existe. Installer le paquet **yum-utils** si ça n'existe pas.
    ```bash
    repoquery --version
    yum -y install yum-utils 
    ```    

18. Après installation de **yum-utils** , que conclure vis à vis de la commande repoquery ?


19. A l'aide de la commande **repoquery**, afficher la liste des fichiers fournis par le paquet httpd
    ```bash
    repoquery -l  httpd-2.4.46-10.fc34.x86_64
    ```    
 
16. Afficher la liste des paquets installés sur la machine à l'aide la commande **rpm**
    ```bash
    rpm -qa
    ```
17. Quelle option peut - on rajouter à la commande précédente pour afficher les dates d'installation des paquets par ordre de dernière installation ?
    ```bash
    rpm -qa --last
    ```    