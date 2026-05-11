*** Settings ***
Resource    ../User_Defined_Keywords/Login_udk.robot
Resource    ../User_Defined_Keywords/Auth_Profile_UDK.robot


*** Test Cases ***
Verify User Login

    Absa Login
    Auth Creation

    Logout