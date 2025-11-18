*** Settings ***
Library           SeleniumLibrary
Library           RequestsLibrary
Library           Collections
Library           String

*** Variables ***
# URLs
${BASE_URL}               https://demoqa.com

# User Credentials
${USERNAME}               ngoctest
${PASSWORD}               !Ngoctest123

# Browser Settings
${BROWSER}                Chrome
${IMPLICIT_WAIT}          10
${EXPLICIT_WAIT}          15

# Global Variables
#${ISBN}                   9781449325862
${BOOK_TITLE}             Design
${BOOK_ENDPOINT}          /BookStore/v1/Books

# Timeouts
${SHORT_WAIT}             2
${MEDIUM_WAIT}            5

*** Keywords ***
Wait For Element And Click
    [Arguments]    ${locator}    ${timeout}=${EXPLICIT_WAIT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Click Element    ${locator}

Wait For Element And Input
    [Arguments]    ${locator}    ${text}    ${timeout}=${EXPLICIT_WAIT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Input Text    ${locator}    ${text}

Scroll To Element
    [Arguments]    ${locator}
    Scroll Element Into View    ${locator}
    Sleep    ${SHORT_WAIT}

Wait For Element And Click With JS
    [Arguments]    ${locator}    ${timeout}=${EXPLICIT_WAIT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    
    # Scroll to element
    Scroll Element Into View    ${locator}
    Sleep    ${SHORT_WAIT}
    
    # Click by JavaScript
    ${element}=    Get WebElement    ${locator}
    Execute Javascript    arguments[0].click();    ARGUMENTS    ${element}