*** Settings ***
Library    SeleniumLibrary

*** Variables ***

*** Keywords ***
Do Something
    Log    Hello, world!
    ${status}=    Set Variable    PASS

    IF    '${status}' == 'PASS'
        Log    Login successful
    END

    ${status}=    Get Text    xpath=//span[@id='message']

    IF    '${status}' == 'Login Successful'
    Click Element    id=dashboard
    END

    ${stock}    Get Text  xpath=//div[@name='stock']
    IF   '${stock}' == 'In stock'
        Click Button  Add To cart
    END

    ${Status}=  Get Text   xapth=status
    IF  '${status}'=='PASS'
         Log     Test passed
    ELSE
        Capture Page Screenshot
    END

    IF   '${status}'== 'Login sucessfull'
        Click Element   dashboard
    ELSE
        Capture Page Screenshot
        Fail  Login Failed
    END

    IF  '${status}' =='success'
        Log  payment complted
    ELSE IF    '${status}' == 'FAILED'
        Capture Page Screenshot
    ELSE IF    '${status}' == 'PENDING'
        Wait Until Element Is Visible    xpath=//button
    ELSE
        Fail
    END

    @{Users}=  Create List    Admin  Manger  Employee
    FOR   ${user}  IN  @{Users}
        Log  ${user}
    END

    @{Products}=  Create List  Laptop Mouse Keyboard
    FOR  ${Product}  IN  @{Products}
        IF  '${Product}' == 'Laptop'
            BREAK
        END
    END

    ${Status}=  Set Variable    processing
    WHILE  '${Status}' != 'Completed'
        Sleep  5s
        ${Status}=  Get Text  id=jobstatus
    END

#TRY / Except

    TRY
      Click Button    id=submit
    EXCEPT
        Capture Page Screenshot
        Log  submit button missing
    END

    TRY
        Click Button    Close Popup
    EXCEPT
        Log  Popup Not present
    END

#Return
    #OrderNumber  ORD12345

    ${order}=  Get Text  xpath=...
    RETURN
    ${order}

    

