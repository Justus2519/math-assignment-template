#! /bin/bash

# You may change this default template method to your liking
default_template="\documentclass[12pt]{article}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{indentfirst}

\title{TITLE HERE}
\date{}
\begin{document}
\maketitle

\section*{(a)}
Mathematical work here




\begin{flushright}$\Box$\end{flushright}
\end{document}"

#echo "$default_template"

if [ -n "$1" ]; then
	if [[ "$1" ==  "help" || "$1" == "-h" ]];then
		echo "generate:"
		echo "generates a folder structure for the homework with your desired assignment names and number of questions"
		echo -e "\t syntax:"
		echo -e "\t>>\tmatg generate ASSIGNMENT_NAME [-v] [-f] [-n=NUM] [-t=TEX_FILE]"
		echo -e "\t options:"
		echo -e "\tv\t verbose mode"
		echo -e "\tf\t overwrites any existing files with the same name"
		echo -e "\tn\t specifies the number of questions to make files for. If no number is specified, only ne file created for the whole assignment"
		echo -e "\tt\t specify a LaTex file to use instead of the default template. Optionally you can modify the default file in the script"
		exit 0
	fi
	if [ "$1" == "generate" ]; then
		a_name=$2
		if [ -n "$a_name" ]; then
			verbose=0
			q_count=0
			forcing=0
			shift 2
			while getopts ":vn:ft:" option; do
				case $option in
				v)
					verbose=1;;
				n) # Enter number of questions
					if ! [[ $OPTARG =~ ^[1-9]+[0-9]*$ ]]; then 
						echo "-n option requires a positive integer" >&2 exit 1
					fi
					q_count=$OPTARG
					;;
				f)
					forcing=1;;
				t) # Enter a .tex file as a template 
					if ! [[ $OPTARG =~ ^.*\.tex$ ]]; then
						echo "file must be a .tex file"
					fi
					default_template=$(<"$OPTARG");;
				\?)
					echo "Error: invalid option found"
					exit;;
				esac
			done
			if [[ -d "$a_name" && "$forcing" -eq 0 ]]; then 
				echo "assignment already exists. If you want to proceed add the -f option. NOTE: this will overwrite any existing LaTex documents!"
				exit 0
			fi
			if (( verbose )); then
				echo "generating assignment with name: $a_name"
				echo "Number of questions: $q_count"
				echo "generating folders"
			fi
			mkdir "$a_name"
			for ((i=1; i<=q_count; i++)); do
				mkdir "${a_name}/Q${i}"
				echo "$default_template" > "${a_name}/Q${i}/${a_name}q${i}.tex"
			done
			if [[ "$q_count" -eq 0 ]]; then
				echo "$default_template" > "${a_name}/${a_name}.tex"
			fi
			if (( verbose )); then
				echo "generation complete"
			fi
			exit 0
		else
			echo "Error, must provide an assignment name"
		fi
		exit 0
	fi
	echo "Invalid command. Valid commands are \"help\" and \"generate\"."
else
	echo "No command stated. Try"
	echo -e ">>\tmatg help"
	echo "for commands and their syntax"
fi
