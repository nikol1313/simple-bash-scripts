#!/bin/bash

menu () {
echo "1) memory monitoring and info"
echo "2) cpu monitoring and info"
echo "3) network monitoring"
echo "4) disk monitoring"
echo "5) See everything at once" 
echo "6) exit the script"
read -r -p "Enter [1-5] :   " answ
if [[ $answ =~ ^[0-9]+$ ]] ; then
	case "$answ" in
		1) mem_mon ;;
		2) cpu_mon ;;
		3) net_mon ;;
		4) disk_mon ;;
		5) all_in ;;
		6) exit 0 ;;
		*)  echo "wrong answer try again" 
			return ;;	
	esac
else 
	echo "Invalid input"
	return

fi
}
warn () { echo -e "\033[31m$1\033[0m"; }  # red text
ok () { echo -e "\033[32m$1\033[0m"; }   # green text
mem_mon () {
local total used free avail swap_total swap_used swap_free prc
read -r total used free avail swap_total swap_used swap_free <<<"$(free -m | awk '
        /Mem:/  {t=$2; u=$3; f=$4; a=$7}
        /Swap:/ {st=$2; su=$3; sf=$4}
        END     {print t,u,f,a,st,su,sf}
    ')"
prc=$((100 *  used / total))
echo "===memory monitor==="
printf "Total Ram:     %s MB\n" "$total"
printf "Used Ram:      %s MB\n" "$used"
printf "Free Ram:      %s MB\n" "$free"
printf "Available Ram: %s MB\n" "$avail"
printf "Usage perc:    %s%%\n" "$prc"
echo ""
printf "Total Swapped Ram:    %s MB\n" "$swap_total"
printf "Used Swapped Ram:     %s MB\n" "$swap_used"
printf "Free swapped Ram:     %s MB\n" "$swap_free"
echo "===================="
if ((  prc > 80 )) ; then
        notify-send  "RAM USAGE IS OVER 80% $prc "
else 
	return
fi

}

cpu_mon () {
local idle_cpu occ_cpu
read idle_cpu occ_cpu <<< $(iostat | awk '/%idle/ {getline; printf "%d %d\n", $6, 100-$6}')

echo "===Cpu monitor==="
printf "Idle Cpu: %s%%\n" "$idle_cpu"
printf "Occupied Cpu: %s%%\n" "$occ_cpu"
echo "================="

if (( occ_cpu > 70 )); then
    echo "CPU USAGE IS OVER 70% ($occ_cpu%%)"
fi

}
disk_mon () {
read -r total used free prc <<<"$(df -h | awk 'NR==4 { print $2, $3, $4, $5}')"
echo "===disk usage==="
printf "Total Storage:      %s \n" "$total"
printf "Total Used:         %s \n" "$used"
printf "Total Free Storage: %s \n" "$free"
printf "Percentage Used:    %s \n" "$prc"
echo "================"
raw=$(echo "$prc" | cut -d'%' -f1)
if [ "$raw" -gt  70 ] ; then
	notify-send  "more than 70% of storage has been used ${raw}%"
else
	echo ""
fi
}
all_in () {
echo""
mem_mon
echo""
cpu_mon
echo""
disk_mon

}
main () {
while true; do
	menu
	sleep 5
done

}
main

