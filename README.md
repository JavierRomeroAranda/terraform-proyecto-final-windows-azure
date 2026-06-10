\# Proyecto Final Terraform - Infraestructura Windows en Azure



Este proyecto despliega una infraestructura Windows en Microsoft Azure utilizando Terraform como herramienta de Infrastructure as Code.



\## Arquitectura desplegada



La infraestructura está formada por:



\- Un Resource Group.

\- Una Virtual Network con direccionamiento `10.0.0.0/16`.

\- Una subnet `10.0.1.0/24`.

\- Un Network Security Group asociado a la subnet.

\- Tres máquinas virtuales Windows Server 2022:

&#x20; - `VM-JUMP`

&#x20; - `VM-APP-01`

&#x20; - `VM-APP-02`

\- Una única IP pública asociada a `VM-JUMP`.



\## Diseño de acceso



La arquitectura sigue un modelo tipo bastión:



```text

Internet -> VM-JUMP -> VM-APP-01 / VM-APP-02

