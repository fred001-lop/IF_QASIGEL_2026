*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    XML
Library    String

Resource    ../resources/VGeneral.robot
Resource    ../resources/common.robot

*** Variables ***

*** Keywords ***

Abrir navegador y ingresar a la web
    Open Browser    ${urlnav}    chrome
    Maximize Browser Window
    #Sleep    5s

Registro Cliente nuevo
    Wait Until Page Contains Element    //span[text()='My Account']    15s
    Click Element    //span[text()='My Account']
    CapturaImagenSinComentarios
    
    Wait Until Page Contains Element    //a[text()='Register']    15s
    Click Element    //a[text()='Register']
    #Sleep    5s

    Wait Until Page Contains Element    //legend[text()='Your Personal Details']    15s
    Input Text    //input[@id='input-firstname']    ${nombre}
    Input Text    //input[@id='input-lastname']    ${apellido}
    Input Text    //input[@id='input-email']    ${email}
    Input Text    //input[@id='input-telephone']    ${telefono}

    Input Text    //input[@id='input-password']    ${password}
    Input Text    //input[@id='input-confirm']    ${password}
    
    CapturaImagenSinComentarios
    
    Click Element    //input[@name='agree']
