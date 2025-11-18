*** Variables ***
${LBL_RESULT_LOCATOR}           css=div[class='rt-table']
#${LBL_bookName_LOCATOR}        xpath=//div[@role='rowgroup']//a
${LBL_bookName_LOCATOR}        css=div[class='rt-tr-group'] a

*** Keywords ***
Get Book ISBN Via API
    [Arguments]    ${bookKeyword}
    
    Create Session    bookstore_api    ${BASE_URL}
    ${response}=    GET On Session    bookstore_api    ${BOOK_ENDPOINT}    expected_status=200
    ${books}=       Get From Dictionary    ${response.json()}    books
    
    # get first book matches to keyword
    FOR    ${book}    IN    @{books}
        ${title}=    Get From Dictionary    ${book}    title
        ${match}=    Evaluate    "${bookKeyword}".lower() in "${title}".lower()
        IF    ${match}
            ${isbn}=    Get From Dictionary    ${book}    isbn
            ${bookTitle}=    Get From Dictionary    ${book}    title
            Log    Found book: ${bookTitle} - ISBN: ${isbn}
            RETURN    ${isbn}
        END
    END
    
    Fail    No book found with keyword: ${bookKeyword}

Add Book Via API
    [Arguments]    ${userId}    ${token}    ${isbn}
    
    ${headers}=    Create Dictionary
    ...    Authorization=Bearer ${token}
    ...    Content-Type=application/json
    
    ${bookList}=    Create List
    ${bookISBN}=    Create Dictionary    isbn=${isbn}
    Append To List    ${bookList}    ${bookISBN}
    
    ${payload}=    Create Dictionary
    ...    userId=${userId}
    ...    collectionOfIsbns=${bookList}
    
    ${response}=      POST On Session    bookstore_api    ${BOOK_ENDPOINT}     expected_status=201
    ...    json=${payload}
    ...    headers=${headers}
    
    Log    Book ${isbn} added to user ${userId}

Verify Add Book Successfully
    [Arguments]    ${bookTitle}
    Scroll To Element    ${LBL_RESULT_LOCATOR} 
    Wait Until Element Is Enabled    ${LBL_RESULT_LOCATOR} 
    ${bookName}=    Get Text    ${LBL_bookName_LOCATOR}
    ${bookName_lower}=    Convert To Lowercase    ${bookName}
    ${keyword_lower}=    Convert To Lowercase    ${bookTitle}
    Should Contain    ${bookName_lower}    ${keyword_lower}
    
