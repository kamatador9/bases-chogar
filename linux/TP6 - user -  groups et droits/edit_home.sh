echo "Bienvenue"
echo "entrez U pour travailler dans votre repertoire"
echo "entrez G pour travailler dans le repertoire de votre groupe"
read CHX

while [ $CHX != 'U' ] && [ $CHX != 'G' ]
do
    echo "Entrez U ou G ..."
    read CHX
done

if [ $CHX == "G" ]
then

    case $USER in
        "u1") export HOME=/home/group1;;
        "u2") export HOME=/home/group1;;
        "u3") export HOME=/home/group2;;
        "u4") export HOME=/home/group2;;
    esac

    cd $HOME
fi