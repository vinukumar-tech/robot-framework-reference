*** Settings ***
Library      SeleniumLibrary
Resource    ../Global_Environment/Global_Env.robot
Resource    ../Object_Repository/Login_obj.robot

Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***

Launch Browser

    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --ignore-certificate-errors
    Open Browser    ${URL}    Chrome    options=${chrome_options}
    Maximize Browser Window


Absa Login

    [Arguments]    ${user}    ${pass}
    Go To    ${URL}
    Wait Until Element Is Enabled    ${username1}    60s
    Input Text    ${username1}    ${user}
    Input Text    ${password}    ${pass}
    Click Element    ${SignIn}


Logout

    Wait Until Element Is Enabled    ${Profile Image}    60s
    Click Element    ${Profile Image}
    Wait Until Element Is Enabled    ${Logout}    60s
    Click Element    ${Logout}