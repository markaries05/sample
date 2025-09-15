*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Screenshot


*** Variables ***


*** Keywords ***

Launch browser chrome
    Open Browser                        https://www.facebook.com/    chrome
    Maximize Browser Window
    Set Browser Implicit Wait           5s
Set TestRail Property
    [Arguments]    ${key}    ${value}
    Set Test Documentation    ${\n}- ${key}: ${value}    append=True

Take Screenshot And Report
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}

Take Screenshot Chrome
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}

Take Screenshot Firefox
    ${browsernames}=    Set Variable    firefox
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}

Take Screenshot Edge
    ${browsernames}=    Set Variable    edge
    ${path} =    Capture Page Screenshot    filename=screenshot-{index}.png
    Set TestRail Property    testrail_attachment    ${path}
