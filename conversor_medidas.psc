Algoritmo conversor_medidas
	Definir kg_a_g, lb_a_g, kg_a_lb Como Real
	Definir km_a_m, m_a_cm, km_a_cm Como Real
	Definir mb_si, gb_si, mb_bin, gb_bin Como Real
	
	kg_a_g <- 1000
	lb_a_g <- 453.59237
	kg_a_lb <- 2.20462 // kg_a_g / lb_a_g
	
	km_a_m <- 1000
	m_a_cm <- 100
	km_a_cm <- 100000 // km_a_m * m_a_cm
	
	mb_si <- 1000000.0
	gb_si <- 1000000000.0
	mb_bin <- 1048576.0
	gb_bin <- 1073741824.0
	
	Definir opcion, subopcion Como Entero
	Definir valor, resultado, pausa Como Real
	
	Repetir
		Limpiar Pantalla
		Escribir " ==================== "
		Escribir "    MENÚ DE MEDIDAS "
		Escribir " ==================== "
		Escribir " 1. Medidas de MASA "
		Escribir " 2. Medidas de LONGITUD "
		Escribir " 3. Medidas de TEMPERATURA "
		Escribir " 4. Medidas de BYTES "
		Escribir " 5. Medidas de TIEMPO "
		Escribir " 6. SALIR "
		Escribir " "
		Escribir " Seleccione una opción (1-6):"; Leer opcion
		
		Segun opcion Hacer
			1: 
				Repetir
					Limpiar Pantalla
					Escribir " =================== "
					Escribir "   MEDIDAS DE MASA "
					Escribir " =================== "
					Escribir "Equivalencias: "
					Escribir "1 kg = ", kg_a_g, "g"
					Escribir "1 lb = ", lb_a_g, "g"
					Escribir "1 kg = ", kg_a_lb, "lb"
					Escribir " "
					Escribir "1. Gramos -> Kilogramos"
					Escribir "2. Gramos -> Libras"
					Escribir "3. Kilogramos -> Gramos"
					Escribir "4. Kilogramos -> Libras"
					Escribir "5. Libras -> Gramos"
					Escribir "6. Libras -> Kilogramos"
					Escribir "7. Volver al menú"
					Escribir "Seleccione (1-7):"; Leer subopcion
					
					Segun subopcion Hacer
						1: Escribir "Ingrese gramos:"; Leer valor; resultado = valor / kg_a_g; Escribir valor," g = ", resultado, "kg"
						2: Escribir "Ingrese gramos:"; Leer valor; resultado = valor / lb_a_g; Escribir valor," g = ", resultado, "lb"
						3: Escribir "Ingrese kilogramos:"; Leer valor; resultado = valor * kg_a_g; Escribir valor," kg = ", resultado, "g"
						4: Escribir "Ingrese kilogramos:"; Leer valor; resultado = valor * kg_a_lb; Escribir valor," kg = ", resultado, "lb (aprox)"
						5: Escribir "Ingrese libras:"; Leer valor; resultado = valor * lb_a_g; Escribir valor," lb = ", resultado, "g"
						6: Escribir "Ingrese libras:"; Leer valor; resultado = valor * (lb_a_g / kg_a_g); Escribir valor," lb = ", resultado, "kg"
					FinSegun
					
					Si subopcion <> 7 Entonces
						Escribir "Presione ENTER para continuar..."; Leer pausa
					FinSi
				Hasta Que subopcion = 7
				
			2: 
				Repetir
					Limpiar Pantalla
					Escribir " ======================="
					Escribir "   MEDIDAS DE LONGITUD "
					Escribir " ======================= "
					Escribir "Equivalencias: "
					Escribir "1 km = ", km_a_m, "m"
					Escribir "1 m = ", m_a_cm, "cm"
					Escribir "1 km = ", km_a_cm, "cm"
					Escribir " "
					Escribir "1. Metro -> Kilómetro"
					Escribir "2. Metro -> Centímetro"
					Escribir "3. Kilómetro -> Metro"
					Escribir "4. Kilómetro -> Centímetro"
					Escribir "5. Centímetro -> Metro"
					Escribir "6. Centímetro -> Kilómetro"
					Escribir "7. Volver al menú"
					Escribir "Seleccione (1-7):"; Leer subopcion
					
					Segun subopcion Hacer
						1: Escribir "Ingrese metros:"; Leer valor; resultado = valor / km_a_m; Escribir valor," m = ", resultado, "km"
						2: Escribir "Ingrese metros:"; Leer valor; resultado = valor * m_a_cm; Escribir valor," m = ", resultado, "cm"
						3: Escribir "Ingrese kilómetros:"; Leer valor; resultado = valor * km_a_m; Escribir valor," km = ", resultado, "m"
						4: Escribir "Ingrese kilómetros:"; Leer valor; resultado = valor * km_a_cm; Escribir valor," km = ", resultado, "cm"
						5: Escribir "Ingrese centímetros:"; Leer valor; resultado = valor / m_a_cm; Escribir valor," cm = ", resultado, "m"
						6: Escribir "Ingrese centímetros:"; Leer valor; resultado = valor / km_a_cm; Escribir valor," cm = ", resultado, "km"
					FinSegun
					
					Si subopcion <> 7 Entonces
						Escribir "Presione ENTER para continuar..."; Leer pausa
					FinSi
				Hasta Que subopcion = 7
				
			3: 
				Repetir
					Limpiar Pantalla
					Escribir " =========================="
					Escribir "   MEDIDAS DE TEMPERATURA  "
					Escribir " ========================== "
					Escribir "Fórmulas: "
					Escribir "F = (C*9/5) + 32"
					Escribir "K = C + 273.15"
					Escribir "C = (F - 32) * 5/9"
					Escribir "K = (F - 32 ) * 5/9 + 273.15"
					Escribir "C = K - 273.15"
					Escribir "F = (K - 273.15) * 9/5 + 32"
					Escribir " "
					Escribir "1. Celsius -> Fahrenheit"
					Escribir "2. Celsius -> Kelvin"
					Escribir "3. Fahrenheit -> Celsius"
					Escribir "4. Fahrenheit -> Kelvin"
					Escribir "5. Kelvin -> Celsius"
					Escribir "6. Kelvin -> Fahrenheit"
					Escribir "7. Volver al menú"
					Escribir "Seleccione (1-7):"; Leer subopcion
					
					Segun subopcion Hacer
						1: Escribir "Ingrese °C:"; Leer valor; resultado = (valor*9/5) + 32; Escribir valor," °C = ", resultado, "°F"
						2: Escribir "Ingrese °C:"; Leer valor; resultado = valor + 273.15; Escribir valor," °C = ", resultado, "K"
						3: Escribir "Ingrese °F:"; Leer valor; resultado = (valor - 32) * 5/9; Escribir valor," °F = ", resultado, "°C"
						4: Escribir "Ingrese °F:"; Leer valor; resultado = (valor - 32) * 5/9 + 273.15; Escribir valor," °F = ", resultado, "K"
						5: Escribir "Ingrese K:"; Leer valor; resultado = valor - 273.15; Escribir valor," K = ", resultado, "°C"
						6: Escribir "Ingrese K:"; Leer valor; resultado = (valor - 273.15) * 9/5 + 32; Escribir valor," K = ", resultado, "°F"
					FinSegun
					
					Si subopcion <> 7 Entonces
						Escribir "Presione ENTER para continuar..."; Leer pausa
					FinSi
				Hasta Que subopcion = 7
				
				
			4: 
				Repetir
					Limpiar Pantalla
					Escribir " =========================="
					Escribir "   MEDIDAS DE BYTES  "
					Escribir " ========================== "
					Escribir "Equivalencias (SI): "
					Escribir "1 MB = ", MB_SI, "bytes"
					Escribir "1 GB = ", GB_SI, "bytes"
					Escribir "1 GB = 1000 MB"
					Escribir " "
					Escribir "Equivalencias (BINARIO): "
					Escribir "1 MiB = ", MB_BIN, "bytes"
					Escribir "1 GiB = ", GB_BIN, "bytes"
					Escribir "1 GiB = 1024 MiB"
					Escribir " "
					Escribir "1. Bytes -> Megabytes (SI)"
					Escribir "2. Bytes -> Gigabytes (SI)"
					Escribir "3. Megabytes -> Bytes (SI)"
					Escribir "4. Gigabytes -> Bytes (SI)"
					Escribir "5. Bytes -> MiB (Binario)"
					Escribir "6. Bytes -> GiB (Binario)"
					Escribir "7. MB -> GB (SI)"
					Escribir "8. GB -> MB (SI)"
					Escribir "9. Volver al menú"
					Escribir "Seleccione (1-9):"; Leer subopcion
					
					Segun subopcion Hacer
						1: Escribir "Ingrese bytes:"; Leer valor; resultado = valor / MB_SI; Escribir valor," B = ", resultado, "MB (SI)"
						2: Escribir "Ingrese bytes:"; Leer valor; resultado = valor / GB_SI; Escribir valor," B = ", resultado, "GB(SI)"
						3: Escribir "Ingrese MB:"; Leer valor; resultado = valor * MB_SI; Escribir valor," MB = ", resultado, "B(SI)"
						4: Escribir "Ingrese GB:"; Leer valor; resultado = valor * GB_SI; Escribir valor," GB = ", resultado, "B(SI)"
						5: Escribir "Ingrese bytes:"; Leer valor; resultado = valor / MB_BIN; Escribir valor," B = ", resultado, "MiB(Binario)"
						6: Escribir "Ingrese bytes:"; Leer valor; resultado = valor / GB_BIN; Escribir valor," K = ", resultado, "GiB(Binario)"
						7: Escribir "Ingrese MB:"; Leer valor; resultado = valor / 1000; Escribir valor," MB = ", resultado, "GB(SI)"
						8: Escribir "Ingrese GB:"; Leer valor; resultado = valor * 1000; Escribir valor," GB = ", resultado, "MB(SI)"
					FinSegun
					
					Si subopcion <> 9 Entonces
						Escribir "Presione ENTER para continuar..."; Leer pausa
					FinSi
				Hasta Que subopcion = 9
				
				
			5: 
				Repetir
					Limpiar Pantalla
					Escribir " ====================="
					Escribir "   MEDIDAS DE TIEMPO "
					Escribir " ====================="
					Escribir "Equivalencias: "
					Escribir "1 minuto = 60 segundos"
					Escribir "1 hora = 60 minutos"
					Escribir "1 hora = 3600 segundos"
					Escribir " "
					Escribir "1. Segundos -> Minutos"
					Escribir "2. Segundos -> Horas"
					Escribir "3. Minutos -> Segundos"
					Escribir "4. Minutos -> Horas"
					Escribir "5. Horas -> Segundos"
					Escribir "6. Horas -> Minutos"
					Escribir "7. Volver al menú"
					Escribir "Seleccione (1-7):"; Leer subopcion
					
					Segun subopcion Hacer
						1: Escribir "Ingrese segundos:"; Leer valor; resultado = valor / 60; Escribir valor," s = ", resultado, "min"
						2: Escribir "Ingrese segundos:"; Leer valor; resultado = valor / 3600; Escribir valor," s = ", resultado, "h"
						3: Escribir "Ingrese minutos:"; Leer valor; resultado = valor * 60; Escribir valor," min = ", resultado, "s"
						4: Escribir "Ingrese minutos:"; Leer valor; resultado = valor / 60; Escribir valor," min = ", resultado, "h"
						5: Escribir "Ingrese horas:"; Leer valor; resultado = valor * 3600; Escribir valor," h = ", resultado, "s"
						6: Escribir "Ingrese horas:"; Leer valor; resultado = valor * 60; Escribir valor," h = ", resultado, "s"
					FinSegun
					
					Si subopcion <> 7 Entonces
						Escribir "Presione ENTER para continuar..."; Leer pausa
					FinSi
				Hasta Que subopcion = 7
				
			6: 
				Limpiar Pantalla
				Escribir "Muchas gracias por usar el conversor. ¡Hasta luego!"
			De Otro Modo:
				Escribir "Presione ENTER para continuar..."; Leer pausa
		FinSegun
	Hasta Que opcion = 6
FinAlgoritmo