#!/usr/bin/bash

#Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"


function ctrl_c(){
    echo -e "\n${redColour}Saliendo...${endColour}\n"
    exit 1
}

trap  ctrl_c INT


function helPanel(){
    echo -e "\n${yellowColour}Uso:${endColour}"
    echo -e "\n${grayColour}Buscar subdominios${yellowColour}:${endColour} -d <ejemplo.com>${endColour}"
    echo -e "${grayColour}Comprobar si esta en linea${yellowColour}:${endColour} -c <ejemplo.com>\n${endColour}"

}


function searchDomains(){
    dominio="$1"
    echo -e "\n${greenColour}Subdominios Encontrados:${endColour}\n"
    curl "https://crt.name/v1/search?apex=$dominio"
}

function analizeDomain(){
    dominio="$1"
    if ping -c 2 $dominio &> /dev/null; then
        echo -e "\n${greenColour}Pagina Disponible: $dominio\n${endColour}"
    else   
        echo -e "\n${redColour}Pagina caida o no disponible: $dominio${endColour}\n"
    fi
}

#read -p "$(echo -e ${yellowColour}"\nIngresa el dominio: "${endColour})" dominio
#curl "https://crt.name/v1/search?apex=$dominio"

declare -i parameter_counter=0

while getopts "d:c:" arg;do
    case $arg in 
        d) dominio="$OPTARG"; let parameter_counter+=1;;
        c) dominio="$OPTARG"; let parameter_counter+=2;;
        h) ;;
    esac
done

if [ $parameter_counter == 1 ]; then
    searchDomains $dominio
elif [ $parameter_counter == 2 ]; then
    analizeDomain $dominio
else
    helPanel
fi

