*** Settings ***
Library    SeleniumLibrary
Library    ../biblioteca/control_de_variables/ControldeVariablesLibrary.py    archivoVariables=${archivoVariables}    pais=${pais}    hoja=${hoja}
Resource    ../resources/keywords.robot    

*** Variables ***
${archivoVariables}    %{archivoVariables=regresivo_v1.xlsx}
${pais}
${hoja}

*** Test Cases ***

TC001 - Registro Cliente
    [Tags]    TC001
    Abrir navegador y ingresar a la web
    Registro Cliente nuevo

