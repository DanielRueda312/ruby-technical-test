# lib/ejercicio2.rb
class Empleado
  attr_reader :nombre, :edad, :salario
  
  def initialize(nombre, edad, salario)
    @nombre = nombre
    @edad = edad
    @salario = salario
  end
  
  # Calcular impuestos según el salario
  def calcular_impuestos
    if @salario > 3000
      @salario * 0.10  # 10% si salario > 3000
    else
      @salario * 0.05  # 5% si salario <= 3000
    end
  end
  
  # Calcular salario neto (salario - impuestos)
  def calcular_salario_neto
    @salario - calcular_impuestos
  end
  
  # Mostrar información del empleado
  def mostrar_informacion
    impuestos = calcular_impuestos
    salario_neto = calcular_salario_neto
    
    puts "=== INFORMACIÓN DEL EMPLEADO ==="
    puts "Nombre: #{@nombre}"
    puts "Edad: #{@edad} años"
    puts "Salario: $#{@salario}"
    puts "Impuestos: $#{impuestos}"
    puts "Salario Neto: $#{salario_neto}"
    puts "Porcentaje de Impuestos: #{(impuestos.to_f / @salario * 100).round(2)}%"
    puts "=" * 35
  end
end

# Función de prueba
def probar_ejercicio2
  puts "=== EJERCICIO 2: CLASE EMPLEADO ==="
  
  # Crear empleados de prueba
  empleados = [
    Empleado.new("Juan Pérez", 25, 5000),
    Empleado.new("María García", 17, 3000),
    Empleado.new("Carlos López", 45, 2000),
    Empleado.new("Ana Martínez", 70, 6000),
    Empleado.new("Luis Rodríguez", 30, 1500)
  ]
  
  # Mostrar información de cada empleado
  empleados.each_with_index do |empleado, index|
    puts "\n--- Empleado #{index + 1} ---"
    empleado.mostrar_informacion
  end
end

# Ejecutar si se llama directamente
if __FILE__ == $0
  probar_ejercicio2
end
