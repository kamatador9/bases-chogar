Lien utile : https://linux.goffinet.org/administration/processus-et-demarrage/processus-linux/#8-priorit%C3%A9-des-processus

#### Exercice 1 : (25 min)
1. Connectez-vous sur un terminal.

2. Affichez le résumé des options possibles de la commande **ps**.
    (option --help.)

3. Consultez la page du manuel électronique concernant la commande **ps**.

4. Listez les processus lancés à partir de votre shell courant.
    (**man**)

5. Listez tous vos processus s’exécutant actuellement sur le système.
    (Utilisez la commande **ps** avec l’option adéquate)

6. Listez tous les processus lancés sur le système (***démons inclus***) en affichant l’identité sous laquelle ils s’exécutent.
    (Cumulez plusieurs options de la commande **ps** )

7. Listez de nouveau tous les processus s’exécutant sur le système de façon détaillée en employant d’autres options de la commande **ps**.

8. Affichez la hiérarchie des processus s’exécutant sur le système.

9. Listez les signaux pouvant être envoyés aux processus. (**kill**)
    
10. Essayez d’arrêter un processus appartenant à un autre utilisateur. Est-ce possible ?
    combinaison de **ps** et de **kill**



#### Exercice 2 : (25 min)
1. Lancer la commande ***sleep 9999*** en arrière-plan.

2. Quels sont le **PID** et le numéro de travail (**job**) du processus **sleep** précédent ?

3. Suspendre le processus **sleep** précédent et vérifier son état.
    (Envoyer le signal **SIGSTOP** au processus avec la commande **kill** )

4. Relancer maintenant le processus **sleep** et vérifier son état.
    (Envoyer le signal **SIGCONT** au processus. Il faut pour cela utiliser son numéro de travail (**job**) )

5. Tuer le processus sleep.
    (Utiliser la commande **kill**.)

6. Récupérer les deux scipts ***consomme.pl*** et ***grosseboucle.pl*** fourni et les rendre exécutables

7. Lancer le script ***consomme.pl*** en arrière-plan.

8. Lancer le script ***grosseboucle.pl*** une fois avec une valeur de gentillesse (**nice**) égale à **10**, une fois avec la valeur de gentillesse égale à **-10**. Lequel est le plus rapide ?
    (Utiliser la commande **nice** pour définir la valeur de gentillesse et la commande **time** pour connaître les temps...)

9. Tuer le processus **consomme.pl** à l’aide de la commande **top**.


#### Exercice 3 : (20 min)  
1.Lancez la commande ***sleep 1111*** en arrière-plan. Que signifie ce qui est retourné à l’écran ?

2. Exécutez toujours en arrière-plan les commandes ***sleep 2222*** et ***sleep 3333***.

3. Lancez en avant-plan la commande ***sleep 4444***. Puis faites en sorte de récupérer la main sur votre shell courant.

4. Listez les travaux (**jobs**) lancés à partir de votre shell courant.

5. Que signifient les caractères **+** et **-** dans la liste précédente ?

6. Relancez l’exécution du processus, suspendu précédemment, en arrière-plan.

7. Lancez la commande ***man sleep*** et positionnez-vous à sa fin.

8. Suspendez le processus **man** sans l’arrêter.

9. Arrêtez le processus ***sleep 1111*** en utilisant son numéro de travail.

10. Arrêtez le processus ***sleep 2222*** en utilisant cette fois son **PID**.

11. Arrêtez le processus ***sleep 3333*** avec la séquence de touches **Ctrl-C**.

12. Retournez sur la page de manuel précédemment ouverte. Vous trouvez-vous toujours au même endroit dans la page ?

13. Quittez le manuel électronique.
