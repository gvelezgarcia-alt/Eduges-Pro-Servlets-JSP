$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force lib | Out-Null
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/org/apache/tomcat/embed/tomcat-embed-core/10.1.62/tomcat-embed-core-10.1.62.jar" -OutFile "lib/tomcat-embed-core.jar"
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/org/apache/tomcat/embed/tomcat-embed-jasper/10.1.62/tomcat-embed-jasper-10.1.62.jar" -OutFile "lib/tomcat-embed-jasper.jar"
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/org/apache/tomcat/embed/tomcat-embed-el/10.1.62/tomcat-embed-el-10.1.62.jar" -OutFile "lib/tomcat-embed-el.jar"
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/jakarta/annotation/jakarta.annotation-api/2.1.1/jakarta.annotation-api-2.1.1.jar" -OutFile "lib/jakarta-annotation.jar"
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/com/h2database/h2/2.3.232/h2-2.3.232.jar" -OutFile "lib/h2-2.3.232.jar"
Invoke-WebRequest -Uri "https://repo.maven.apache.org/maven2/org/eclipse/jdt/ecj/3.21.0/ecj-3.21.0.jar" -OutFile "lib/ecj.jar"
Write-Host "Bibliotecas descargadas."
