*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Screenshot
Resource    ../../test/testttt/controller.robot

Test Setup    Launch browser test
Test Teardown    Close All Browsers

*** Variables ***

${tcname}
${testname}
*** Test Cases ***
test1
    Set Global Variable    ${tcname}    test1
    Take Screenshot TestRail
    Take Screenshot TestRail
    Sleep    1s
    
test2
    Set Global Variable    ${tcname}    test2
    Take Screenshot TestRail
    Sleep    1s    
test3
    Set Global Variable    ${tcname}    test3
    Take Screenshot TestRail
    Sleep    1s
test4
    Set Global Variable    ${tcname}    test4
    Take Screenshot TestRail
    Sleep    1s
*** Keywords ***
Launch browser test
    Open Browser                        https://www.facebook.com/    chrome
    Maximize Browser Window
    Set Browser Implicit Wait           5s

Set TestRail Property
    [Arguments]    ${key}    ${value}
    Set Test Documentation    ${\n}- ${key}: ${value}    append=True

Take Screenshot And Report
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}

Take Screenshot TestRail
    ${screenshot_dir}=    Set Variable    Screenshots/test2/${testname}
    Create Directory    ${screenshot_dir}
    ${path} =    Capture Page Screenshot    filename=${screenshot_dir}${/}${tcname}-screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}
    