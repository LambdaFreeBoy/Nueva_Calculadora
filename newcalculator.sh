#!/bin/bash
while true; do
 echo " =======BIENVENIDO A LA CALCULADORA======= " #Las lineas echo establecen la interfaz gráfica del menú
 echo "                                           "
 echo "  ================MENÚ==================   "
 echo "             Escoja una opción             "
 echo "  ╔════════════════════════════════════╗   "
 echo "                                           "
 echo "              1. SUMAR                     "
 echo "              3. PRODUCTO                  "
 echo "	             5. SALIR                     "
 echo "                                           "
 echo "  ╚════════════════════════════════════╝   "
 echo "                                           "
 read opcion #Permite que la variable 'opción' almacene la opción elegida por el usuario
 if [ "$opcion" -eq 1 ]; then
  echo "======SUMA======"
  echo "Escribe un número y después el otro"
  read a #Toma un primer valor ingresado por el usuario
  read b #Después un segundo, este proceso se repetirá en todo el programa
  suma=$(echo "scale=3; $a + $b" |bc) #Utiliza basic calculator que se recomienda instalar
  echo " ╔════════════════════════════════════╗"
  echo "                                       "
  echo " La suma total es de: 	        $suma  "
  echo "                                       "
  echo " ╚════════════════════════════════════╝"
 fi
 if [ "$opcion" -eq 3 ]; then
  echo "======PRODUCTO======"
  echo "Escribe un número después del otro"
  read e
  read f
  prod=$(echo "scale=3;$e*$f" |bc) #Producto de los valores ingresados
  echo " ╔════════════════════════════════════╗"
  echo "                                       "
  echo " El producto es de: 	        $prod  "
  echo "                                       "
  echo " ╚════════════════════════════════════╝"
 fi
 if [ "$opcion" -eq 5 ]; then
  echo "====== HASTA OTRO CÁLCULO ======"
  echo " GRACIAS POR USAR LA CALCULADORA"
  exit #Con el exit damos establecemos una salida del ciclo
 fi
 if ! [[ "$opcion" =~ ^[1-5]+$ ]]; then #Si el usuario ingresa una opción que no sea 1-5 envía un mensaje
  echo "╔═══════════════════════════════════╗"
  echo "                                    "
  echo "                                    "
  echo "Por favor ingresar una opción válida"
  echo "                                    "
  echo "                                    "
  echo "╚═══════════════════════════════════╝"
 fi #Termina el proceso y vuelve al menú
done
