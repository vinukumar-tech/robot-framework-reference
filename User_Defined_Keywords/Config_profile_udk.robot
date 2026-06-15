*** Settings ***
Library      SeleniumLibrary
Resource    ../Object_Repository/Config_Profile_obj.robot
Library    String
Library    DateTime
Library    Collections
Library    OperatingSystem


*** Keywords ***

Select Config Menu
    Wait Until Element Is Visible    xpath=//p[text()='Home']    30s

    @{elements}=    Get WebElements    ${MENU_ITEMS}

    FOR    ${element}    IN    @{elements}
        ${text}=    Get Text    ${element}

        IF    '${text}' == 'Config'
            Click Element    ${element}
            BREAK
        END
    END

Config Profile Management
     [Arguments]    ${profile_name}
    Wait Until Element Is Visible    ${config profile management}    30s
    Click Element    ${config profile management}

    Sleep    2s

    @{dropdown_items}=    Get WebElements    ${CONFIG_DROPDOWN}

    FOR    ${item}    IN    @{dropdown_items}
        ${text}=    Get Text    ${item}

        IF    '${text}' == '${profile_name}'
            Click Element    ${item}
            BREAK
        END
    END