*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${EVENT PAGE URL}  file:///C:/Users/ArukaZ/robottest/Lab10/Registration.html
${SUCCESS URL}     file:///C:/Users/ArukaZ/robottest/Lab10/Success.html
${BROWSER}         Firefox
${DELAY}           1

*** Keywords ***
Open Register Page
    Open Browser    ${EVENT PAGE URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Page Should Contain    Event Registration

Input First Name
    [Arguments]    ${firstname}
    Input Text    id:firstname    ${firstname}

Input Last Name
    [Arguments]    ${lastname}
    Input Text    id:lastname    ${lastname}

Input Organization
    [Arguments]    ${organization}
    Input Text    id:organization    ${organization}

Input Email
    [Arguments]    ${email}
    Input Text    id:email    ${email}

Input Phone Number
    [Arguments]    ${phone}
    Input Text    id:phone    ${phone}

Click Register Button
    Click Button    id:registerButton

Go to Success Page
    Location Should Contain    ${SUCCESS URL}

*** Test Cases ***
Open Event Registration Page
    Open Register Page
    Close Browser

Register Success
    Open Register Page
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Go to Success Page
    Close Browser

Empty First Name
    Open Register Page
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your first name!!
    Close Browser
