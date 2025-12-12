Exo 1 :  Redirections
1. Ecrire le message **Ma configuration** dans le fichier ***/etc/monfichierdeconfiguration***
   ```bash
    echo "Ma configuration" > /etc/monfichierdeconfiguration
   ```

2. lister le contenu du repertoire courant et sauvegarder dans le fichier  ***listing.txt***
    ```bash
      ls -al > listing.txt
    ```
3. Faire une copie du fichier ***listing.txt*** en ***listing.txt.copy***
   ```bash    
   cat listing.txt > listing.txt.copy
   ``` 

4. rajouter une nouvelle ligne dans le fichier ***listing.txt***
    ```bash
    echo "nouvelle ligne" >> listing.txt
    ```
  
5. Lire sur l'entrée jusqu'a ce qu'on rencontre le mot "STOP"
    ```bash 
    cat << STOP
    ```
6. Rediriger la sortie dans un fichier **sortie.log**, les messages d'erreurs dans un ficher **erreur.log**
    ```bash
    touch toto && ls toto titi > sortie.log 2> erreur.log
    ```    