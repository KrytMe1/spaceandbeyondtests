*** Settings ***
Library           Selenium2Library
Library           Collections
Library           String

*** Test Cases ***
Login into space and beyond
    Open Browser    https://demo.testim.io/    firefox
    Click Element    //*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text    //*[@id="login"]/div[1]/input    ecsedi
    Input Text    //*[@id="login"]/div[2]/input    12345678
    Click Element    //*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Sleep    5s
    ${name}=    Get Text    //*[@id="app"]/div/header/div/div[2]/ul/div/button/span[1]
    ${name}=    Replace String    ${name}    search_for=HELLO,  replace_with=${EMPTY}     count=1
    ${name}=    String.Replace String Using Regexp    ${name}    \\s+    ${EMPTY}
    ${name}=    Convert To Lower Case    ${name}
    Should Be Equal    ${name}     john
    Close Browser

Checking empty lines
    Open Browser    https://demo.testim.io/    firefox
    Click Element    //*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text    //*[@id="login"]/div[1]/input    \
    Input Text    //*[@id="login"]/div[2]/input    \
    Click Element    //*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Element Should Be Visible    //*[@id="login"]/div[1]/span[3]
    Sleep    5s

Logout
    Open Browser    https://demo.testim.io/    firefox
    Click Element    //*[@id="app"]/div/header/div/div[2]/ul/li/button
    Input Text    //*[@id="login"]/div[1]/input    Ecsedi
    Input Text    //*[@id="login"]/div[2]/input    12345678
    Click Element    //*[@id="app"]/div/section[3]/div/div[2]/div/nav/button[2]
    Sleep    5s
    Click Element    //*[@id="app"]/div/header/div/div[2]/ul/div/button/span[1]
    Click Element    //*[@id="app"]/div/header/div/div[2]/ul/div/ul/li/a
    ${test}=    Get Text    //*[@id="app"]/div/header/div/div[2]/ul/li/button
    ${test}=    Convert To Lower Case    ${test}
    Should Be Equal    ${test}     log in
    Close Browser