*** Variables ***
${BOOKSTORE_URL}            ${BASE_URL}/books
${TXT_SEARCH_LOCATOR}       id:searchBox
${BOOK_LINK}                css:.rt-tr-group .action-buttons a
${NO_ROWS_FOUND}            css:div.rt-noData 
${ROW_BOOK}                 .rt-tr-group

*** Keywords ***
Navigate To Search Book Page
    Open Browser     ${BOOKSTORE_URL}    ${BROWSER}

Input Book Name
    [Arguments]    ${bookName}
    Wait For Element And Input     ${TXT_SEARCH_LOCATOR}   ${bookName}

Check All Search Results Contain Keyword Or NoData
    [Arguments]    ${bookKeyword}
    ${elements}=    Get WebElements    ${BOOK_LINK}
    ${count}=    Get Length    ${elements}

    IF    ${count} == 0
        Element Text Should Be    ${NO_ROWS_FOUND}    No rows found
    ELSE
        FOR    ${el}    IN    @{elements}
            ${text}=    Get Text    ${el}
            Should Contain    ${text}    ${bookKeyword}    msg=Book title does not match search keyword
            Log     Book ${text} contains keyword ${bookKeyword}
        END
    END

Clear Search Box    
    Clear Element Text    ${TXT_SEARCH_LOCATOR}
    Log    Search box cleared