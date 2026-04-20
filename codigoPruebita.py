"""
1. comentarios YA
2. loops (while, for) YA
3. booleanos YA
4. variables YA
5. condicionales (if, elif, else) YA
6. funciones (def) YA
7. strings YA
"""

#Funcion para ver si un número es par

def esPar(n):
    return n%2==0

def sumatoria(rep, sum):
    for x in range(0, rep):
                    num = int(input("Dame un número entero para sumar: "))
                    sum+=num
    return sum

'''
    RETURN:
        • true = par
        • false = impar
'''

def menu():
    print("---------------------MENÚ---------------------")
    accion = int(input("Elige entre estas opciones del menú:\n"
                       "1. Ver si un número entero es par\n"
                       "2. Sumar x cantidad de números enteros\n"
                       "3. Salir\n----------------------------------------------\n"))
    return accion

while True:
    accion = menu()
    match accion:
        case 1:
            num = int(input("\nDame un número entero para ver si es par: "))
            resp_esPar = esPar(num)

            if resp_esPar == True:
                print(f"\n{num} es par.\n")

            elif resp_esPar == False:
                print(f"\n{num} es impar.\n")
            else:
                print("\nHubo un error, intenta más tarde.\n3")

        case 2:
            cantidadDeNumerosASumar = int(input("\n¿Cuántos números enteros quieres sumar? "))
            suma = 0
            resp = sumatoria(cantidadDeNumerosASumar, suma)
            print(f'\nLa suma es: {resp}\n')

        case 3:
            break
    

