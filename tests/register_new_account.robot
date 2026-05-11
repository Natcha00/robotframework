*** Settings ***
Documentation    Register a new account on the QA Hive eCommerce demo site.
Resource         ../resources/ecommerce_registration.resource
Suite Setup      Open Browser To Register Page
Suite Teardown   Close All Browsers

*** Test Cases ***
Register New Account
    [Documentation]    Register with email, password, name, and gender, then verify redirect to eCommerce.
    ${email}=    Generate Unique Email
    Fill Registration Form    ${email}    TestPass123!    Test User    male
    Submit Registration
    Registration Should Succeed
    User Should Be On ECommerce Page
