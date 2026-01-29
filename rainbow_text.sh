# Hello From Bash! :)

# Function to print text with rainbow effect
rainbow() {
    local text="$1"
    local colors=(31 32 33 34 35 36 37)
    local length=${#text}
    
    for (( i=0; i<length; i++ )); do
        local color=${colors[$((i % ${#colors[@]}))]}
        printf "\e[${color}m${text:i:1}\e[0m"
    done
    echo
}

# Call the function
rainbow "Hello From Bash! :)"
