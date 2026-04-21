*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC_001 E2E Compra
    Open Browser    https://www.demoblaze.com/    chrome
    Maximize Browser Window

    Wait Until Page Contains Element    css=a[href='prod.html?idp_=6']
    Click Element    css=a[href='prod.html?idp_=6']

    Wait Until Page Contains    Sony xperia z5
    Page Should Contain    Sony xperia z5

    Click Element    xpath=//a[contains(text(),'Add to cart')]

    Sleep    2s
    Handle Alert    ACCEPT

    Click Link    id:cartur

    Wait Until Element Is Visible    xpath=//td[text()='Sony xperia z5']    timeout=10s

    Click Button    xpath=//button[contains(text(),'Place Order')]

    Wait Until Element Is Visible    id:orderModal
    Input Text    id:name    JUAN PABLO
    Input Text    id:country    MEXICO
    Input Text    id:city    CIUDAD OBREGON
    Input Text    id:card    1234567890123456
    Input Text    id:month    05
    Input Text    id:year    2005

    Click Button    xpath=//button[contains(text(),'Purchase')]

    Wait Until Page Contains    Thank you for your purchase!
    Page Should Contain    Thank you for your purchase!

    Click Button    xpath=//button[contains(text(),'OK')]

    Close Browser