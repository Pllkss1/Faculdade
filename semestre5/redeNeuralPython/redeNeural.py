import numpy as np

# Função sigmoide
def sigmoid(x):
    return 1 / (1 + np.exp(-x))

# Derivada da sigmoide
def sigmoid_derivative(x):
    return x * (1 - x)

# Matriz de entrada (exemplo clássico binário)
X = np.array([[0,0,1],
              [0,1,1],
              [1,0,1],
              [1,1,1]])

# Saídas desejadas
y = np.array([[0],
              [1],
              [1],
              [1]])

# Inicialização dos pesos
np.random.seed(1)
weights = np.random.rand(3,1)

# Treinamento
for i in range(1000000):
    
    # Propagação para frente
    input_layer = X
    outputs = sigmoid(np.dot(input_layer, weights))
    
    # Cálculo do erro
    error = y - outputs
    
    # Cálculo do delta
    adjustments = error * sigmoid_derivative(outputs)
    
    # Atualização dos pesos
    weights += np.dot(input_layer.T, adjustments)

# Resultado final
print("Pesos finais:")
print(weights)

print("\nSaída após treinamento:")
print(outputs)