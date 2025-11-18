*** Settings ***
Resource          ../conf/config.resource

*** Variables ***
${BTN_LOGOUT_LOCATOR}       //button[contains(text(),'Log out')]

*** Keywords ***
Logout 
    Scroll To Element     ${BTN_LOGOUT_LOCATOR}
    Wait For Element And Click With JS    ${BTN_LOGOUT_LOCATOR}