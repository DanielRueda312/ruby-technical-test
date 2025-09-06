# lib/ejercicio1.rb
def numero_mas_repetido(array)
  return nil if array.empty?
  
  # Contar frecuencia de cada número
  frecuencia = {}
  array.each do |numero|
    frecuencia[numero] = (frecuencia[numero] || 0) + 1
  end
  
  # Encontrar el número con mayor frecuencia
  numero_mas_frecuente = frecuencia.max_by { |numero, count| count }
  
  # Retornar el número (no la frecuencia)
  numero_mas_frecuente[0]
end

# Función de prueba
def probar_ejercicio1
  puts "=== EJERCICIO 1: NÚMERO MÁS REPETIDO ==="
  
  # Casos de prueba
  casos = [
    [1, 2, 3, 2, 2, 4, 5, 2],
    [1, 1, 1, 1],
    [5, 5, 5, 2, 2, 2, 2],
    [1, 2, 3, 4, 5],
    [-1, -2, -1, -3, -1, -4, -5],
    [0, -1, 0, 1, 0, -1, 0],
    [-5, -3, -5, -3, -1, -1, -5, -3],
    []
  ]
  
  casos.each_with_index do |array, index|
    resultado = numero_mas_repetido(array)
    puts "Caso #{index + 1}: #{array} → #{resultado}"
  end
end

# Ejecutar si se llama directamente
if __FILE__ == $0
  probar_ejercicio1
end
