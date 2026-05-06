*** Settings ***
Library      SeleniumLibrary
Resource    ../Global_Environment/Global_Env.robot

Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***  
DRE Login 

   SeleniumLibrary.Open Browser  ${URL}   browser=Chrome  options=add_argument("--ignore-certificate-errors");add_experimental_option("detach", True)
   Sleep  3s
    Wait Until Element Is Enabled   ${username1}  60s
    #Wait Until Page Contains   Username  
    Set Focus To Element    ${username1}
    SeleniumLibrary.Input Text     ${username1}    ${users} 
    SeleniumLibrary.Input Text     ${password}    ${pwd} 
    Maximize Browser Window   
    SeleniumLibrary.Click Element     ${SignIn}   
