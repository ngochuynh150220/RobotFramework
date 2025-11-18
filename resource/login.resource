*** Variables ***
${LOGIN_URL}                          ${BASE_URL}/login
${TXT_USERNAME_LOCATOR}               id:userName
${TXT_PASSWORD_LOCATOR}               id:password
${BTN_LOGIN_LOCATOR}                  id:login
${LBL_USERNAME_VALUE_LOCATOR}         id:userName-value

*** Keywords ***
Navigate to Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}

Login With Credentials
    [Arguments]    ${username}    ${password}
    
    Wait For Element And Input    ${TXT_USERNAME_LOCATOR}    ${username}
    Wait For Element And Input    ${TXT_PASSWORD_LOCATOR}    ${password}
    Scroll To Element    ${BTN_LOGIN_LOCATOR}
    Wait For Element And Click With JS    ${BTN_LOGIN_LOCATOR}
    Sleep    ${MEDIUM_WAIT} 
    
    Log    Logged in with username: ${username}

Verify Login Success  
    Wait Until Location Contains    profile    ${EXPLICIT_WAIT}
    Wait Until Page Contains Element    ${LBL_USERNAME_VALUE_LOCATOR}    ${EXPLICIT_WAIT}
    
    ${displayed_username}=    Get Text    ${LBL_USERNAME_VALUE_LOCATOR}
    Should Be Equal As Strings    ${displayed_username}    ${username}
    Log    Login verified successful for: ${USERNAME}

Get Token From Browser
    ${cookie_obj}=    Get Cookie    token
    ${token}=    Set Variable    ${cookie_obj.value}
    Should Not Be Empty    ${token}    Token not found in cookies
    [Return]    ${token}

Get User ID From Browser
    ${cookie_obj}=    Get Cookie    userID
    ${user_id}=    Set Variable    ${cookie_obj.value}
    Should Not Be Empty    ${user_id}    User ID not found in cookies
    [Return]    ${user_id}