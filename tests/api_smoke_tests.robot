*** Settings ***
Resource    ../resources/api_keywords.resource
# This runs once before any tests in this file start
Suite Setup    Create API Session

*** Test Cases ***
Verify User 1 Profile Data
    [Documentation]    Validates that the API returns the correct name for User ID 1.
    ${user_data}=    Get User By ID    1
    # Validation
    Dictionary Should Contain Value    ${user_data}    Leanne Graham
    Log    Successfully verified user: ${user_data['name']}

Verify Response Time
    [Documentation]    Quick check to ensure the endpoint is responsive.
    ${response}=    GET On Session    mysession    /users/2
    # Ensure the request takes less than 2 seconds
    Should Be True    ${response.elapsed.total_seconds() < 2}