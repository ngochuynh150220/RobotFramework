*** Settings ***
Resource            ../conf/config.resource
Resource            ../resource/login.resource
Resource            ../resource/addBook.resource
Resource            ../resource/profilePage.resource
Resource            ../resource/logout.resource
Resource            ../resource/deleteBook.resource
Test Teardown       Close Browser

*** Test Cases ***
Delete Book Successfully
     Add and Delete Book    ${USERNAME}    ${PASSWORD}

*** Keywords ***
Add and Delete Book
    [Arguments]    ${USERNAME}   ${PASSWORD}
    Navigate to Login Page
    Login With Credentials    ${USERNAME}   ${PASSWORD}
    Verify Login Success
    
    # Get token and user ID
    ${token}=    Get Token From Browser
    ${user_id}=    Get User ID From Browser
    ${isbn}=    Get Book ISBN Via API    ${BOOK_TITLE}

    Add Book Via API    ${userId}    ${token}    ${isbn}
    Logout
    Login With Credentials         ${USERNAME}   ${PASSWORD}
    Navigate To Profile Page
    Verify Add Book Successfully  ${BOOK_TITLE}   
    Delete Book          ${BOOK_TITLE}
    Input Book Name      ${BOOK_TITLE}
    Verify Delete Book Successfully    ${BOOK_TITLE}
    Logout