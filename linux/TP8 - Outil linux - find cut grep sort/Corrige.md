#### Exercice 1 : find

2. ```bash
    cd
    find .
    ```

3. ```bash
    find /bin/ /lib/
    ```
4.  ```bash
    find chapitre5 -type d 
    find chapitre5 -type f 
    ```
5. ```bash
    cd chapitre5 
    find . -name 'fic*'
    ```
6. ```bash
    find / -size +10000k -o -perm 4755 2>/dev/null
    ```
7. 
    ```bash
    find /etc -name 'p*' -exec file {} \; 2> /dev/null 
    ```
8. ```bash
    find /home/tux/chapitre5 -name 'fic*'
    find /home/tux/chapitre5 -name 'fic*' -ok rm {} \; 
    find /home/tux/chapitre5 -name 'fic*' 
    find . -name "fic*[0-9]*" -ok rm {} \;
    ```


#### Exercice 2 : grep cut et sort 
1. ```bash
   ps -ef | grep bash 
   ```
2. ```bash
   grep http /etc/services 
   ```
3. ```bash
    grep -w http /etc/services 
    ```
4. ```bash
    grep -v home /etc/passwd  
    ```
5. ```bash
    grep -c sbin /etc/passwd 
    ```
6. ```bash
    grep -ri tux /etc/ 2>/dev/null 
    ```
7. ```bash
    grep -n tux /etc/* 2>/dev/null
    ```
8. ```bash
    grep -i iana services  
    ```
9. ```bash 
   cut -f1,3 -d: /etc/group 
   ```
10. ```bash 
    ls -l /etc 
    ls -l /etc | cut -c 2-10,26-31,45- 
    ls -l /etc | awk '{print $1,$5,$9}'
    ```
11. ```bash
    sort /etc/passwd 
    ```
12. ```bash
    sort -k5 -t: /etc/passwd  
    # elle trie le cinquième champ (-k5) du fichier en utilisant le séparateur de champs -t
    ```
13. ```bash
    sort -k3 -t: -n /etc/passwd  
    # trie numériquement (-n) le troisième champ (-k3) du fichier en utilisant le séparateur de champs -t
    ```
14. ```bash
    ls -l /etc | sort -k5 -n -r 
    # La commande suivante trie numériquement (-n), du plus grand au plus petit (-r), le cinquième champ (-k5) de la sortie de la commande ls -l en utilisant le séparateur de champs par défaut (un ou plusieurs caractères d’espacement)
    ```