#!/bin/bash

menu () {
echo "================================"
echo -e "Enter 1 to add new user: "
echo "================================"
echo -e "Enter 2 to delete the user:  "
echo "================================"
echo -e "Enter 3 to list users: "
echo "================================"
echo -e "Enter 4 to exit: "
echo "================================"
read -r -p "Enter:  " men
case  "$men"  in 
	1) user_add ;;
	2) user_del ;;
	3) user_list ;;
	4) exit 0 ;;
esac
}
user_add () {

echo "================================"
	read -r -p "enter the name of new user: " newuser
echo "================================"
	if  [[ -z "$newuser" ]] ; then 
		echo "Enter the valid name" 
	elif [[ "$newuser" =~ ^[0-9]+$ ]]; then
		echo "word contains numbers, try again:"
	elif id "$newuser" &> /dev/null ; then 
		echo "This user already exists"
	else
echo "================================"
		read -r -p "are you sure to add user $newuser ?: y/n: " yn
echo "================================"
		if [[ "$yn" ==  "y" ]] ; then
		 sudo useradd "$newuser"
echo "================================"
		 echo  "user: $newuser has been added"
echo "================================"
		 id "$newuser"
		else 
			exit 0
		fi
	fi
}
user_del () { 
	users=$(grep '/home' /etc/passwd | awk -F':' '{print $1}')
	echo "$users"
	read -r -p "enter the user name you wanna delete: " dluser
		if echo "$users" |  grep -qx "$dluser" ; then 
			read -r -p "Are you sure you wanna delete user $dluser; type y/n: " yn1
			if [[ "$yn1" ==  "y" ]] ; then
				sudo userdel "$dluser"
				echo "The user $dluser had been deleted"
		 	else 	
				echo "Exiting without deleting..."
			fi
		else
		 echo "Provide valid user name"
		fi
}
user_list () {
	echo "Heres the list of users:"
	echo "_________________________________________"
	grep '/home' /etc/passwd | nl | awk -F':' '{print $1}'
	echo "$users"
	echo "_________________________________________"

}

main () {
while true; do 
menu
done
}
main
