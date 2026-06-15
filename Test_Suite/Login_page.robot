*** Settings ***
Resource    ../User_Defined_Keywords/Login_udk.robot
Resource    ../User_Defined_Keywords/Config_profile_udk.robot
#Suite Setup     Launch Browser
Test Setup       Launch Browser
Test Teardown    Close Browser

*** Variables ***
${VALID_USER}        diwaMasterUser
${VALID_PASSWORD}    Tecnotree#5

*** Test Cases ***

TC01 - Valid Login
    [Documentation]    Verify user can login with valid credentials
    [Tags]    Smoke    Login
    Log    Starting Valid Login Test
    Absa Login    ${VALID_USER}    ${VALID_PASSWORD}
    Log    Login successful    
    Wait Until Page Contains    Home    30s
    Set Test Message    Login validation completed successfully

TC02 - Invalid Username
   [Documentation]    Verify user cannot login with invalid username        
    [Tags]    Smoke    Login    Negative
    Log    Testing invalid username
    Absa Login    wronguser    ${VALID_PASSWORD}
    Page Should Contain    Invalid
    Set Test Message    Invalid username test completed

TC03 - Invalid Password
   [Documentation]    Verify user cannot login with invalid password
    [Tags]    Smoke    Login    Negative
    Log    Testing invalid password
    Absa Login    ${VALID_USER}    wrongpwd
    Page Should Contain    Invalid
    Set Test Message    Invalid password test completed

TC04 - Invalid Username And Password
   [Documentation]    Verify user cannot login with invalid username and password
    [Tags]    Smoke    Login    Negative
    Log    Testing invalid username and password
    Absa Login    wronguser    wrongpwd
    Page Should Contain    Invalid
    Set Test Message    Invalid username and password test completed

TC05 - Blank Username
   [Documentation]    Verify user cannot login with blank username
    [Tags]    Smoke    Login    Negative
    Log    Testing blank username
    Absa Login    ${EMPTY}    ${VALID_PASSWORD}
    Page Should Contain Element    ${username1}
    Set Test Message    Blank username test completed

TC06 - Blank Password
   [Documentation]    Verify user cannot login with blank password
    [Tags]    Smoke    Login    Negative
    Log   Testing blank password
    Absa Login    ${VALID_USER}    ${EMPTY}
    Page Should Contain Element    ${password}
    Set Test Message    Blank password test completed

TC07 - Blank Username And Password
   [Documentation]    Verify user cannot login with blank username and password
    [Tags]    Smoke    Login    Negative
    Log    Testing blank username and password
    Absa Login    ${EMPTY}    ${EMPTY}
    Page Should Contain Element    ${SignIn}
    Set Test Message    Blank username and password test completed

TC08 - Verify Logout
   [Documentation]    Verify user can logout successfully
    [Tags]    Smoke    Login    Positive
    Log    Testing logout functionality
    Absa Login    ${VALID_USER}    ${VALID_PASSWORD}
    Logout
    Wait Until Element Is Visible    ${username1}    30s
    Set Test Message    Logout validation completed successfully

TC09 - Verify Username Field Visible
   [Documentation]    Verify username field is visible on the login page
    [Tags]    Smoke    Login    Positive
    Wait Until Element Is Visible    ${username1}    30s
    Set Test Message    Username field is visible

TC10 - Verify Password Field Visible
   [Documentation]    Verify password field is visible on the login page
    [Tags]    Smoke    Login    Positive
    Wait Until Element Is Visible    ${password}    30s
    Set Test Message    Password field is visible

TC11 - Verify Login Button Visible
   [Documentation]    Verify login button is visible on the login page
    [Tags]    Smoke    Login    Positive
    Wait Until Element Is Visible    ${SignIn}    30s
    Set Test Message    Login button is visible

TC12 - Verify Password Masking
   [Documentation]    Verify password field is masked
    [Tags]    Smoke    Login    Positive
    Wait Until Element Is Visible    ${password}    30s
    ${type}=    Get Element Attribute    ${password}    type
    Should Be Equal    ${type}    password
    Set Test Message    Password masking validation completed

TC13 - Verify Page Title
    [Documentation]    Verify login page title
    [Tags]    Login    UI
    Title Should Be    DIWA
    Set Test Message    Login page title verified

TC14 - Verify Login Page URL
    [Documentation]    Verify login page URL
    [Tags]    Login    UI
    Location Should Contain    diwa-web-ui
    Set Test Message    Login page URL verified

TC15 - Verify Password Field Type
    [Documentation]    Verify password field is masked
    [Tags]    Login    Security
    ${type}=    Get Element Attribute    ${password}    type
    Should Be Equal    ${type}    password
    Set Test Message    Password masking verified

TC16 - Verify Username Field Enabled
    [Documentation]    Verify username field is enabled
    [Tags]    Login    UI
    Element Should Be Enabled    ${username1}
    Set Test Message    Username field enabled

TC17 - Verify Password Field Enabled
    [Documentation]    Verify password field is enabled
    [Tags]    Login    UI
    Element Should Be Enabled    ${password}
    Set Test Message    Password field enabled

TC18 - Verify Login Button Enabled
    [Documentation]    Verify login button is enabled
    [Tags]    Login    UI
    Element Should Be Enabled    ${SignIn}
    Set Test Message    Login button enabled

TC19 - Username With Special Characters
    [Documentation]    Verify login with special characters in username
    [Tags]    Login    Negative
    Absa Login    @@@@    ${VALID_PASSWORD}
    Page Should Contain    Invalid
    Set Test Message    Special character validation verified

TC20 - Password With Special Characters
    [Documentation]    Verify login with special characters in password
    [Tags]    Login    Negative
    Absa Login    ${VALID_USER}    @@@@
    Page Should Contain    Invalid
    Set Test Message    Password special character validation verified

TC21 - Username With Leading Spaces
    [Documentation]    Verify login with leading spaces in username
    [Tags]    Login    Negative
    Absa Login         ${VALID_USER}    ${VALID_PASSWORD}
    Set Test Message    Leading space validation executed

TC22 - Verify Forgot Password Link Visible
    [Documentation]    Verify forgot password link visibility
    [Tags]    Login    UI
    Page Should Contain    Forgot Password
    Set Test Message    Forgot password link verified