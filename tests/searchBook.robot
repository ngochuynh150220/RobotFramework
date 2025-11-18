*** Settings ***
Resource          ../conf/config.resource
Resource          ../resource/searchBook.resource
Library           DataDriver    file=../testdata/searchBook.xlsx
Test Teardown     Close Browser

*** Test Cases ***
Search Book With Multiple Results
    [Template]    Search Book

*** Keywords ***
Search Book
    [Arguments]    ${bookKeyword}
    Navigate To Search Book Page
    Input Book Name     ${bookKeyword}
    Check All Search Results Contain Keyword Or NoData    ${bookKeyword}
    Clear Search Box