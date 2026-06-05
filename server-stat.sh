echo -e "\e[32m---------------CPU usage---------------"
top -bn1 | grep "Cpu(s)"
echo -e "\e[34m-------------Memory usage---------------"
free -h
echo -e "\e[33m---------------Disk usage----------------"
lsblk | grep "nvme0n1"
echo -e "\e[35m------------Top 5 CPU process------------"
top -b -n 1 | awk 'NR>7 {print $12, $9}'| head -n 5
echo -e "\e[31m------------Top 5 RAM process------------"
top -b -n 1 | awk 'NR>7 {print $12, $10}'| head -n 5
echo -e "\e[36m------------UPTIME------------"
uptime
echo -e "\e[37m------------OS Version------------"
echo $(cat /etc/os-release) | cut -d'"' -f2
