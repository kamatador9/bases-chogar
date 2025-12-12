#### Exercice 1 : Archivage et compression
  Source : https://www.exelib.net/linux/archivage-et-compression.html
  correction : https://www.exelib.net/linux/archivage-et-compression.html#solution-tab
1. ```bash
   mkdir mybackups
   ```
2. ```bash
   user@localhost:~$cd mybackups
   user@localhost:~/mybackups$ tar -cf archive.tar /etc/udev
   ```

3. ```bash
   user@localhost:~/mybackups$ tar -tf archive.tar
   ``` 

4. ```bash
   user@localhost:~/mybackups$ tar -czf archive.tar.gz /etc/udev
   ```


5. ```bash
   user@localhost:~/mybackups$ tar -xzf archive.tar.gz -C ~
   ```
6. ```bash
   user@localhost:~/mybackups$ tar -uzf archive.tar.gz /etc/hosts
   ```
7. ```bash
   user@localhost:~$ cp /usr/share/dict/linux.words ~
   user@localhost:~$ gzip linux.word
   ```      

8. ```bash
   user@localhost:~$ gzip -l linux.words.gz
   ```

9. ```bash
   user@localhost:~$ gunzip linux.words.gz
   ```

10. ```bash
    user@localhost:~$ bzip2 linux.words
    user@localhost:~$ bunzip2 linux.words
    ```
11. ```bash
    user@localhost:~$ zip linux.words.zip linux.words
    ```

12. ```bash
    user@localhost:~$ zip -r udev.zip /etc/udev
    ```

13. ```bash
    user@localhost:~$ unzip -l udev.zip
    ```

14. ```bash
    user@localhost:~$ unzip udev.zip
    ```