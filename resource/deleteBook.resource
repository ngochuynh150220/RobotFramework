*** Settings ***
Resource    ../resource/searchBook.resource
Resource    ../conf/config.resource         

*** Variables ***
${TXT_SEARCH_LOCATOR}           id:searchBox
${BTN_DELETE_LOCATOR}           id:delete-record-undefined
${BTN_CLOSE_ALERT_LOCATOR}      id:closeSmallModal-ok

*** Keywords ***
Delete Book
    [Arguments]    ${BOOK_TITLE}
    Input Book Name    ${BOOK_TITLE}
    Click Delete Button
    Close Alert
    Alert Should Be Present    Book deleted.    ACCEPT

Click Delete Button
    Wait For Element And Click With JS      ${BTN_DELETE_LOCATOR}

Close Alert
    Click Element    ${BTN_CLOSE_ALERT_LOCATOR}

Verify Delete Book Successfully
    [Arguments]    ${BOOK_TITLE}
    Element Should Not Be Visible    xpath: //a[text()="${BOOK_TITLE}"]
