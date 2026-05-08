*** Settings ***
Library      SeleniumLibrary
Resource    ../Object_Repository/Auth_Profile_obj.robot
Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***  
Auth creation

Click Element      ${Config tab }   
Click Element      ${config profile management}
Click Element      ${Authorization profile}