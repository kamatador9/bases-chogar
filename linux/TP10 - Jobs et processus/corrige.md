Lien utile : https://linux.goffinet.org/administration/processus-et-demarrage/processus-linux/#8-priorit%C3%A9-des-processus


#### Exercice 1 : 

1. Connectez-vous sur un terminal

2. ```bash
    ps --help
    ```


3. Consultez la page du manuel électronique concernant la commande ps.
    ```man ps```

4. Listez les processus lancés à partir de votre shell courant.
    ```bash
    ps
    ```

5. Listez tous vos processus s’exécutant actuellement sur le système.
    ```bash
    ps -u  
    ```

6. Listez tous les processus lancés sur le système (démons inclus) en affichant l’identité sous laquelle ils s’exécutent.
    ```bash
    ps aux
    ```

7. Listez de nouveau tous les processus s’exécutant sur le système de façon détaillée en employant d’autres options de la commande ps.
    ```bash
    ps -ef
    ```

8. Affichez la hiérarchie des processus s’exécutant sur le système.
    ```bash
    ps -u --forest
    yum install psmisc
    pstree  
    ```

9. Listez les signaux pouvant être envoyés aux processus.
    ```bash
    kill -l 
    ```

10. Essayez d’arrêter un processus appartenant à un autre utilisateur. Est-ce possible ?
    ```bash
    ps -ef 
    kill  pid
    kill -9 pid
    ```
    Seul l’administrateur système root a le droit d’envoyer des signaux à des processus ne lui appartenant pas.


Exercice 2 : 
1. ```bash
    [root] sleep 9999 & 
    [1] 1770
    ```
2. Le numéro de travail et le PID du processus ont été affichés lorsque le processus a été lancé en arrière-plan, le numéro de travail étant présenté entre crochets, suivi du **PID**. Il est possible de retrouver ultérieurement ces informations avec les commandes **ps** ou **pidof**, et **jobs**:
    ```bash
    [root] ps aux | grep -v grep | grep sleep 
    root     1770  0.0  0.8  3660  524 pts/0   S   02:43   0:00 sleep 9999 
    [root] pidof sleep 
    1770  
    [root] jobs 
    [1]+  Running                 sleep 9999 &
    ```

3. ```bash
    [root] kill -sigstop 1770
    ```
    ou
    ```bash
    [root] kill -sigstop %1
    ```
    ou
    ```bash
    [root] kill -19 1770
    ```
    ou
    ```bash
    [root] kill -19 %1
    ```
    puis 
    ```bash
    [root] jobs 
    [1]+  Stopped                 sleep 9999
    ```

4. ```bash
    [root] kill -sigcont %1
    ```
    ou
    ```bash
    [root] kill -18 %1
    ```
    ou
    ```bash
    [root] jobs 
    [1]+  Running                 sleep 9999 &
    ```


5. ```bash
    [root] kill 1770 
    [1]+  Complété              sleep 9999
    ```

7. ```bash 
    [root] chmod +x *.pl
    [root]./consomme.pl &
    ```

8. ```bash 
    [root] time nice -n 19 ./grosseboucle.pl
    [root] time nice -n 2 ./grosseboucle.pl
    ```


9. on lance top
    ensuite on tape  -k au clavier
    on saisi le pid souhaité
    on saisi le nom du signal à envoyer
    on valide



#### Exercice 3 : 
1. ```bash
    sleep 1111 &
    ```
2. La séquence de touches permettant de suspendre un processus en avant-plan est **Ctrl-Z**.
    ```bash
    [vagrant]$ sleep 2222 & 
    [2] 2786 
    [vagrant]$ sleep 3333 & 
    [3] 2788 
    ```

3. ```bash
   [vagrant]$ sleep 4444 
   [4]+  Stopped                 sleep 4444 
   ```
4. ```bash
    [vagrant]$ jobs 
    [1]   Running                 sleep 1111 & 
    [2]   Running                 sleep 2222 & 
    [3]-  Running                 sleep 3333 & 
    [4]+  Stopped                 sleep 4444    
   ```
5. Le signe **+** indique le dernier processus manipulé et le signe **-** le précédent.

6. 	```bash
    [vagran]$ bg %4 
    [4]+ sleep 4444 & 
    ```
    PS : Il est aussi possible de ne taper que la commande ```bg``` sans préciser le numéro de travail; le processus correspondant à la commande ***sleep 4444*** étant le dernier manipulé, ce sera celui considéré par défaut.

7. ```bash
    [vagrant]$ man sleep 
    ```

8. La séquence de touches permettant de suspendre un processus en avant-plan est [Ctrl]-Z.
    ```bash
    [5]+  Stopped                 man sleep 
    [vagrant]$ 
    ```

9. ```bash
    [vagrant]$ jobs -l
    kill %<numéro de travail>
    ```

10. ```bash
    [vagrant]$ jobs -l
    [vagrant]$ kill <PID>
    [vagrant]$ jobs -l 
    ```

11. ```bash
    [vagrant]$ jobs 
    ```

12. ```bash
    [vagrant]$ jobs
    [4]-  Running                 sleep 4444 & 
    [5]+  Stopped                 man sleep 
    [vagrant]$ fg %5 
    ```
    Le processus n’ayant pas été arrêté mais seulement suspendu, on se retrouve à la même position dans la page du manuel électronique.

13. La touche permettant de quitter le manuel électronique est **q**.
