 #!/bin/bash

# Calculator using IF statements

echo "================================"
echo "    SIMPLE CALCULATOR"
echo "================================"

# Prompt user to enter two numbers
read -p "Enter two numbers: " num1 num2

# Display menu for operation selection
echo "
Select an operation:
1. Addition
2. Subtraction
3. Multiplication
4. Division
"
read -p "Enter your choice (1-4): " choice

# Perform calculation based on user's choice
if [ "$choice" -eq 1 ]; then
    SUM=$(echo "scale=2; $num1 + $num2" | bc)
    echo "Sum: $SUM"
elif [ "$choice" -eq 2 ]; then
    DIFF=$(echo "scale=2; $num1 - $num2" | bc)
    echo "Difference: $DIFF"
elif [ "$choice" -eq 3 ]; then
    PROD=$(echo "scale=2; $num1 * $num2" | bc)
    echo "Product: $PROD"
elif [ "$choice" -eq 4 ]; then
    if [ "$num2" == "0" ]; then
        echo "Error: Cannot divide by zero!"
    else
        DIV=$(echo "scale=2; $num1 / $num2" | bc)
        echo "Division: $num1 / $num2 = $DIV"
    fi
else
    echo "Invalid choice"
fi
    
