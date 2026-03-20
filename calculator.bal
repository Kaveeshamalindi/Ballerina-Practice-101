import ballerina/io;
import ballerina/regex; //Regular Expression - can identify patterns of String

public function main() {
    io:print ("Enter Calculation ( num expresion num ):");
    string input = io:readln();
    

    string[] parts = regex:split(input.trim()," ");
    

    if parts.length() != 3 {
        io:println("Error: Please Enter Exactly 3 values seperated by spaces !");
        return;
    }

    string num1Result = parts[0];
    string op = parts[1];
    string num2Result = parts[2];

    float|error num1 = float:fromString(num1Result);
    float|error num2 = float:fromString(num2Result);

    if num1 is error {
        io:println("Error: Invalid first number !");
        return;
    }

    if num2 is error {
        io:println("Error: Invalid second number !");
        return;
    }

    float result = 0;
    match op{
        "+" =>{
            result = num1 + num2;
        }
        "-" =>{
            result = num1 - num2;
        }
        "*" =>{
            result = num1 * num2;
        }
        "/" =>{
            if num2==0.0{
                io:println("Error: Division by zero cannot be defined !");
            }
            result = num1 / num2;
        }
         _ => {
            io:println("Error: Invalid operation... please chech again... !");
            io:println("Use: +,-,*,/");
            return;
         }
    }
    io:println(string `${num1} ${op} ${num2} = ${result}`);

}
