*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BASE_URL}           https://web-demo.qahive.com
${REGISTER_URL}       ${BASE_URL}/e-commerce/register
${ECOMMERCE_URL}      ${BASE_URL}/e-commerce/product-list
${BROWSER}            chrome

*** Keywords ***
Open Browser To Register Page
    Open Browser    ${REGISTER_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    css:[data-testid="loginLink"]
    Click Element    css:[data-testid="loginLink"]
    Wait Until Page Contains Element    css:[data-testid="email"]

Generate Unique Email
    ${timestamp}=    Get Time    epoch
    ${email}=    Set Variable    auto_${timestamp}@example.com
    RETURN    ${email}

Fill Registration Form
    [Arguments]    ${email}    ${password}    ${name}    ${gender}
    Input Text    css:[data-testid="email"]    ${email}
    Input Text    css:[data-testid="password"]    ${password}
    Input Text    css:[data-testid="name"]    ${name}
    Click Element    css:[data-testid="${gender}"]

Submit Registration
    Click Element    css:[data-testid="submit"]

Registration Should Succeed
    Wait Until Page Contains    User Created! Redirecting...    timeout=10s

User Should Be On ECommerce Page
    Wait Until Location Contains    /e-commerce/product-list    timeout=15s
    Wait Until Page Contains    eCommerce    timeout=10s
    Wait Until Page Contains    Add to cart    timeout=10s
