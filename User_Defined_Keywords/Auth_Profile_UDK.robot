*** Settings ***
Library      SeleniumLibrary
Resource    ../Object_Repository/Auth_Profile_obj.robot
Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***
Auth creation

    # ${count}=    Get Element Count    xpath=//div[@role='button']//p
    # Log To Console    Menu Count = ${count}

    # @{elements}=    Get WebElements    xpath=//div[@role='button']//p

    # FOR    ${element}    IN    @{elements}
    #     ${text}=    Get Text    ${element}
    #     Log To Console    ${text}
    # END

    Wait Until Element Is Visible    xpath=//p[text()='Home']    30s
    @{elements}=    Get WebElements    ${MENU_ITEMS}

    FOR    ${element}    IN    @{elements}
    ${text}=    Get Text    ${element}

        IF    '${text}' != ''
            Log To Console    ${text}
        END
    END