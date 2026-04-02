*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Keywords ***
Create API Session
    [Documentation]    Establishes a connection to the target server.
    Create Session    alias=mysession    url=${BASE_URL}    verify=True

Get User By ID
    [Arguments]    ${user_id}
    [Documentation]    Fetches user data and returns the JSON body.
    ${response}=    GET On Session    mysession    /users/${user_id}
    Status Should Be    200    ${response}
    RETURN    ${response.json()}