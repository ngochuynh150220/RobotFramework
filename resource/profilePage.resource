*** Settings ***
Resource    ../conf/config.resource

*** Variables ***
${BTN_PROFILE_LOCATOR}          css=.show #item-3 > .text

*** Keywords ***
Navigate To Profile Page
    Scroll To Element             ${BTN_PROFILE_LOCATOR} 
    Wait For Element And Click With JS    ${BTN_PROFILE_LOCATOR}