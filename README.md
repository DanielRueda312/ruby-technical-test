# 🧪 Prueba Técnica Ruby - Semi-Senior Developer

Esta es la solución completa para la prueba técnica de programación Ruby, desarrollada por Daniel Felipe Rueda Mariño.

## 📋 Descripción General

La prueba técnica consiste en 4 ejercicios de programación en Ruby que demuestran diferentes habilidades técnicas:

1. **Lógica de programación** - Encontrar el número más repetido en un array
2. **Clases y objetos** - Clase Empleado con cálculo de impuestos
3. **Manejo de archivos** - Contar líneas de un archivo
4. **API REST** - API CRUD para entidad Producto con Sinatra

## 🛠️ Tecnologías Utilizadas

- **Ruby 3.4.5** - Lenguaje de programación principal
- **Sinatra 3.0** - Framework web para la API REST
- **JSON** - Manejo de datos JSON
- **Rackup & Puma** - Servidor web para Sinatra

## 📁 Estructura del Proyecto

```
ruby-technical-test/
├── lib/                    # Código fuente de los ejercicios
│   ├── ejercicio1.rb       # Lógica de programación
│   ├── ejercicio2.rb       # Clases y objetos
│   ├── ejercicio3.rb       # Manejo de archivos
│   └── ejercicio4.rb       # API REST
├── api/                    # Servidor API REST
│   └── server.rb           # Servidor Sinatra
├── data/                   # Archivos de datos
│   └── datos.txt           # Archivo de prueba
├── test/                   # Directorio de tests (vacío)
├── Gemfile                 # Dependencias del proyecto
├── resultado.txt           # Archivo generado por ejercicio 3
└── README.md               # Este archivo
```

## 🚀 Instalación y Configuración

### Prerrequisitos
- Ruby 3.4.5 o superior
- Gem (gestor de paquetes de Ruby)

### Instalación de Dependencias
```bash
# Instalar dependencias
gem install sinatra json rackup puma

# O usando bundle (recomendado)
bundle install
```

## 📚 Ejercicios Implementados

### 1. Lógica de Programación - Número Más Repetido

**Archivo**: `lib/ejercicio1.rb`

**Descripción**: Función que encuentra el número que aparece más veces en un array.

**Funcionalidades**:
- Maneja arrays vacíos (retorna `nil`)
- Resuelve empates retornando el primer número encontrado
- Funciona con números positivos, negativos y cero
- Formato de salida claro con casos de prueba

**Ejecutar**:
```bash
ruby lib/ejercicio1.rb
```

**Casos de prueba incluidos**:
- `[1, 2, 3, 2, 2, 4, 5, 2]` → `2`
- `[1, 1, 1, 1]` → `1`
- `[5, 5, 5, 2, 2, 2, 2]` → `2`
- `[1, 2, 3, 4, 5]` → `1`
- `[-1, -2, -1, -3, -1, -4, -5]` → `-1`
- `[0, -1, 0, 1, 0, -1, 0]` → `0`
- `[-5, -3, -5, -3, -1, -1, -5, -3]` → `-5`
- `[]` → `nil`

### 2. Clases y Objetos - Clase Empleado

**Archivo**: `lib/ejercicio2.rb`

**Descripción**: Clase Empleado que calcula impuestos basados en el salario.

**Atributos**:
- `nombre` - Nombre del empleado
- `edad` - Edad del empleado
- `salario` - Salario del empleado

**Métodos**:
- `calcular_impuestos` - Calcula impuestos según el salario
- `calcular_salario_neto` - Calcula salario neto (salario - impuestos)
- `mostrar_informacion` - Muestra información completa del empleado

**Reglas de impuestos**:
- Si salario > 3000: 10% de impuestos
- Si salario ≤ 3000: 5% de impuestos

**Ejecutar**:
```bash
ruby lib/ejercicio2.rb
```

**Ejemplo de salida**:
```
=== INFORMACIÓN DEL EMPLEADO ===
Nombre: Juan Pérez
Edad: 25 años
Salario: $5000
Impuestos: $500.0
Salario Neto: $4500.0
Porcentaje de Impuestos: 10.0%
```

### 3. Manejo de Archivos - Contador de Líneas

**Archivo**: `lib/ejercicio3.rb`

**Descripción**: Script que cuenta las líneas de un archivo y guarda el resultado.

**Funcionalidades**:
- Cuenta líneas del archivo `data/datos.txt`
- Escribe el resultado en `resultado.txt`
- Manejo de errores si el archivo no existe
- Mensaje de confirmación

**Ejecutar**:
```bash
ruby lib/ejercicio3.rb
```

**Archivos generados**:
- `resultado.txt` - Contiene el número de líneas encontradas

### 4. API REST - CRUD de Productos

**Archivos**: `lib/ejercicio4.rb` y `api/server.rb`

**Descripción**: API REST completa para gestión de productos usando Sinatra.

**Endpoints disponibles**:
- `GET /` - Información de la API
- `GET /productos` - Listar todos los productos
- `GET /productos/:id` - Obtener un producto por ID
- `POST /productos` - Crear un nuevo producto
- `PUT /productos/:id` - Actualizar un producto
- `DELETE /productos/:id` - Eliminar un producto

**Ejecutar**:
```bash
# Mostrar información de la API
ruby lib/ejercicio4.rb

# Iniciar servidor
ruby api/server.rb
```

**Servidor disponible en**: `http://localhost:4567`

**Ejemplos de uso con curl**:
```bash
# Listar productos
curl http://localhost:4567/productos

# Crear producto
curl -X POST http://localhost:4567/productos \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Tablet","precio":300,"stock":10}'

# Actualizar producto
curl -X PUT http://localhost:4567/productos/1 \
  -H "Content-Type: application/json" \
  -d '{"precio":1200}'

# Eliminar producto
curl -X DELETE http://localhost:4567/productos/1
```

## 🧪 Pruebas y Validación

### Ejecutar todos los ejercicios
```bash
# Ejercicio 1 - Lógica de programación
ruby lib/ejercicio1.rb

# Ejercicio 2 - Clases y objetos
ruby lib/ejercicio2.rb

# Ejercicio 3 - Manejo de archivos
ruby lib/ejercicio3.rb

# Ejercicio 4 - API REST (información)
ruby lib/ejercicio4.rb

# Ejercicio 4 - API REST (servidor)
ruby api/server.rb
```

### Verificar archivos generados
```bash
# Verificar resultado del ejercicio 3
cat resultado.txt

# Verificar archivo de datos
cat data/datos.txt
```

## 📊 Características Técnicas

### Manejo de Errores
- Validación de entrada en todos los ejercicios
- Manejo de archivos inexistentes
- Validación de datos JSON en la API
- Códigos de estado HTTP apropiados

### Código Limpio
- Comentarios descriptivos
- Nombres de variables claros
- Funciones bien estructuradas
- Separación de responsabilidades

### Documentación
- README completo con ejemplos
- Comentarios en el código
- Instrucciones de instalación
- Casos de prueba incluidos

## 🎯 Criterios de Aceptación Cumplidos

- ✅ **Ejercicio 1**: Función que encuentra el número más repetido
- ✅ **Ejercicio 2**: Clase Empleado con cálculo de impuestos
- ✅ **Ejercicio 3**: Script para contar líneas de archivo
- ✅ **Ejercicio 4**: API REST con operaciones CRUD
- ✅ **Código ejecutable**: Todos los ejercicios son ejecutables
- ✅ **Instrucciones claras**: Documentación completa incluida

## 👨‍💻 Autor

**Daniel Felipe Rueda Mariño**
- Desarrollado como parte de la prueba técnica para Semi-Senior Ruby Developer
- Fecha: Septiembre 2025

## 📄 Licencia

Este proyecto es parte de una prueba técnica y está disponible para evaluación.

---

**¡Gracias por revisar mi solución!** 🚀
