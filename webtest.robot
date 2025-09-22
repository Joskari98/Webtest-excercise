*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Facebook register
    Open Browser    http://www.facebook.com/r.php    Chrome
    ...    options=add_experimental_option("detach", True)
    
    Sleep    3

    Maximize Browser Window
    Click Element    xpath=/html/body/div[3]/div[2]/div/div/div/div/div[3]/div[2]/div/div[2]/div[1]/div/div[1]/div/span/span        

    Sleep    1
    Click Element    name:firstname
    Input Text    name:firstname    Donald

    Click Element    name:lastname
    Input Text    name:lastname    Duck

    Click Element    name:reg_email__    
    Input Text    name:reg_email__    donald.duck@example.com

    Click Element    name:reg_passwd__
    Input Password    name:reg_passwd__    VerySecurePWD
    Sleep    1

    Click Element    id=month
    Select From List By Label    id:month    tammi

    Click Element    id=day
    Select From List By Value    id=day    1

    Click Element    id=year
    Select From List By Value    id=year    2000

    Select Radio Button    sex    2

    Set Screenshot Directory    C:\\Robot Framework
    Capture Page Screenshot    screen1.png

    Close Browser

*** Test Cases ***
NY Times
    Open Browser    https://www.nytimes.com/    Chrome
    ...    options=add_experimental_option("detach", True)

    Sleep    3

    Maximize Browser Window
    Click Button    xpath=/html/body/div[1]/div/div[3]/div/div/div[2]/div[1]/button[3]
    ${count}=    Get Element Count    xpath=/html/body/div[2]/div[2]/div[1]/div[2]/header/div[4]/nav/ul/li[*]/a
    Log To Console    ${count}
    ${referencePosition}=    Get Vertical Position    xpath=/html/body/div[2]/div[2]/div[1]/div[2]/header/div[4]/nav/ul/li[1]/a

    FOR    ${index}    IN RANGE    2    ${count}
        Log    ${index}
        ${testPosition}=    Get Vertical Position    xpath=/html/body/div[2]/div[2]/div[1]/div[2]/header/div[4]/nav/ul/li[${index}]/a

        Should Be Equal    ${referencePosition}    ${testPosition}
    END