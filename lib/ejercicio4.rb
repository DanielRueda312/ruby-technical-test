# lib/ejercicio4.rb
require 'sinatra'
require 'json'

# Configuración
set :port, 4567
set :bind, '0.0.0.0'

# Almacenamiento en memoria (simulando base de datos)
$productos = [
  { id: 1, nombre: "Laptop", precio: 1000.0, stock: 5 },
  { id: 2, nombre: "Mouse", precio: 25.0, stock: 50 },
  { id: 3, nombre: "Teclado", precio: 75.0, stock: 30 }
]

# Contador para IDs únicos
$next_id = 4

# Middleware para JSON
before do
  content_type :json
end

# GET /productos - Listar todos los productos
get '/productos' do
  $productos.to_json
end

# GET /productos/:id - Obtener un producto por ID
get '/productos/:id' do
  id = params[:id].to_i
  producto = $productos.find { |p| p[:id] == id }
  
  if producto
    producto.to_json
  else
    status 404
    { error: "Producto no encontrado" }.to_json
  end
end

# POST /productos - Crear un nuevo producto
post '/productos' do
  begin
    data = JSON.parse(request.body.read)
    
    # Validar datos requeridos
    unless data['nombre'] && data['precio'] && data['stock']
      status 400
      return { error: "Faltan datos requeridos: nombre, precio, stock" }.to_json
    end
    
    # Crear nuevo producto
    nuevo_producto = {
      id: $next_id,
      nombre: data['nombre'],
      precio: data['precio'].to_f,
      stock: data['stock'].to_i
    }
    
    $productos << nuevo_producto
    $next_id += 1
    
    status 201
    nuevo_producto.to_json
    
  rescue JSON::ParserError
    status 400
    { error: "JSON inválido" }.to_json
  end
end

# PUT /productos/:id - Actualizar un producto
put '/productos/:id' do
  id = params[:id].to_i
  producto = $productos.find { |p| p[:id] == id }
  
  unless producto
    status 404
    return { error: "Producto no encontrado" }.to_json
  end
  
  begin
    data = JSON.parse(request.body.read)
    
    # Actualizar campos si se proporcionan
    producto[:nombre] = data['nombre'] if data['nombre']
    producto[:precio] = data['precio'].to_f if data['precio']
    producto[:stock] = data['stock'].to_i if data['stock']
    
    producto.to_json
    
  rescue JSON::ParserError
    status 400
    { error: "JSON inválido" }.to_json
  end
end

# DELETE /productos/:id - Eliminar un producto
delete '/productos/:id' do
  id = params[:id].to_i
  producto = $productos.find { |p| p[:id] == id }
  
  unless producto
    status 404
    return { error: "Producto no encontrado" }.to_json
  end
  
  $productos.delete(producto)
  { message: "Producto eliminado correctamente" }.to_json
end

# Ruta de prueba
get '/' do
  { 
    message: "API REST de Productos funcionando",
    endpoints: [
      "GET /productos - Listar productos",
      "GET /productos/:id - Obtener producto",
      "POST /productos - Crear producto",
      "PUT /productos/:id - Actualizar producto",
      "DELETE /productos/:id - Eliminar producto"
    ]
  }.to_json
end

# Función para probar la API
def probar_ejercicio4
  puts "=== EJERCICIO 4: API REST CON SINATRA ==="
  puts "Para probar la API:"
  puts "1. Ejecuta: ruby lib/ejercicio4.rb"
  puts "2. Abre tu navegador en: http://localhost:4567"
  puts "3. O usa curl para probar los endpoints"
  puts ""
  puts "Ejemplos de curl:"
  puts "curl http://localhost:4567/productos"
  puts "curl -X POST http://localhost:4567/productos -H 'Content-Type: application/json' -d '{\"nombre\":\"Tablet\",\"precio\":300,\"stock\":10}'"
  puts "curl -X PUT http://localhost:4567/productos/1 -H 'Content-Type: application/json' -d '{\"precio\":1200}'"
  puts "curl -X DELETE http://localhost:4567/productos/1"
end

# Ejecutar si se llama directamente
if __FILE__ == $0
  probar_ejercicio4
  puts "\nIniciando servidor en http://localhost:4567"
  puts "Presiona Ctrl+C para detener"
  Sinatra::Application.run!
end
