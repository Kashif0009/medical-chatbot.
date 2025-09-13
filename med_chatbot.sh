#!/bin/bash

DB="medicines.txt"

echo "-------------------------------------"
echo " 🩺 Medical Learning Chatbot "
echo "-------------------------------------"
echo "Type the medicine name to learn about it."
echo "Type 'exit' to quit."
echo

while true; do
    read -p "👉 Enter medicine name: " med
    
    if [[ "$med" == "exit" ]]; then
        echo "👋 Goodbye! Keep learning medicine."
        break
    fi

    # Search medicine in database
    info=$(grep -i "^$med|" "$DB")

    if [[ -n "$info" ]]; then
       name=$(echo "$info" | cut -d"|" -f1)
       use=$(echo "$info" | cut -d"|" -f2)
       side=$(echo "$info" | cut -d"|" -f3)
                                                                       

       echo "💊 Medicine: $name"
       echo "✅ Use: $use"
       echo "⚠️ Side effects: $side"
    else
       echo "❌ Sorry, I don't have info about '$med'."
    fi

    echo
  done                                                                                                           
