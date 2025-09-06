# lib/ejercicio3.rb

# Función para contar líneas de un archivo
def contar_lineas_archivo(ruta_archivo)
  begin
    # Verificar si el archivo existe
    unless File.exist?(ruta_archivo)
      puts "Error: El archivo '#{ruta_archivo}' no existe."
      return 0
    end
    
    # Contar líneas del archivo
    contador = 0
    File.foreach(ruta_archivo) do |linea|
      contador += 1
    end
    
    puts "El archivo '#{ruta_archivo}' tiene #{contador} líneas."
    contador
    
  rescue => e
    puts "Error al leer el archivo: #{e.message}"
    0
  end
end

# Función de prueba
def probar_ejercicio3
  puts "=== EJERCICIO 3: MANEJO DE ARCHIVOS ==="
  
  # Ruta del archivo
  archivo = "data/datos.txt"
  
  puts "--- Contar líneas del archivo ---"
  numero_lineas = contar_lineas_archivo(archivo)
  
  # Escribir resultado en archivo resultado.txt
  File.open("resultado.txt", "w") do |file|
    file.puts "El archivo '#{archivo}' tiene #{numero_lineas} líneas."
  end
  
  puts "Resultado guardado en 'resultado.txt'"
end

# Ejecutar si se llama directamente
if __FILE__ == $0
  probar_ejercicio3
end
