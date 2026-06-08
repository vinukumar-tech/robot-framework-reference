*** Settings ***
Library      SeleniumLibrary
Resource    ../Global_Environment/Global_Env.robot
Resource    ../Object_Repository/Login_obj.robot

Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***  
Absa Login 

  # SeleniumLibrary.Open Browser  ${URL}   browser=Chrome  options=add_argument("--ignore-certificate-errors");add_experimental_option("detach", True)
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --ignore-certificate-errors
    Call Method    ${chrome_options}    add_experimental_option    detach    ${True}

    Open Browser    ${URL}    Chrome    options=${chrome_options}

    Sleep  3s
    Wait Until Element Is Enabled   ${username1}  60s
    #Wait Until Page Contains   Username  
    Set Focus To Element    ${username1}
    SeleniumLibrary.Input Text     ${username1}    ${users} 
    SeleniumLibrary.Input Text     ${password}    ${pwd} 
    Maximize Browser Window   
    SeleniumLibrary.Click Element     ${SignIn}   

    # Wait Until Keyword Succeeds    10s    1s    Alert Should Be Present
    # Handle Alert    ACCEPT


Logout 
      Sleep  3s
      Wait Until Element Is Enabled   ${Profile Image}  60s
      SeleniumLibrary.Click Element     ${Profile Image} 
      Wait Until Element Is Enabled   ${Logout}  60s

      SeleniumLibrary.Click Element     ${Logout}
