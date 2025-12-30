import subprocess, os

while True:
    usuario = input("Usuário para limpar TEMP: ").strip()
    if usuario:
        if os.path.exists("limpar_temp.bat"):
            subprocess.run(["limpar_temp.bat", usuario], shell=True)
            break
        else:
            print("Erro: limpar_temp.bat não encontrado!")
            break