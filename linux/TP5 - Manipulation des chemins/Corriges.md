#### Exercice 1 : 
##### [Voici](https://www.exelib.net/linux/manipulation-des-chemins.html#solution-tab) la source 
1. ```bash
    ulrich@fedora:~$ pwd
    ```
2. ```bash
    ulrich@fedora:~$ cd /
    ulrich@fedora:/$ pwd
    ```
3. ```bash 
    ulrich@fedora:/$ cd ~
    # ou
    ulrich@fedora:~$ cd /home/nom_utilisateur
    ```
4. ```bash
    cd ~root
    pwd
    ```
5. ```bash
    cd /usr/bin
    /usr/bin$
    ```
6. ```bash
    root@fedora:/usr/bin$ cd ..
    ```
7. ```bash
    root@fedora:/usr$ cd share/doc
    # ou 
    root@fedora:/usr$ cd ./share/doc
    ```
8. ```bash
    root@fedora:/usr/share/doc$ cd ../dict
    ```
9. ```bash
    root@fedora:/usr/share/dict$ cd ~ 
    # ou 
    root@fedora:/usr/share/dict$ cd
    ```