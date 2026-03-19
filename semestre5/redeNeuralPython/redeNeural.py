import numpy as np

# Função sigmoide
def sigmoid(x):
    return 1 / (1 + np.exp(-x))

# Derivada da sigmoide
def sigmoid_derivative(x):
    return x * (1 - x)

# Entradas
X = np.array([[0,0,1],
              [0,1,1],
              [1,0,1],
              [1,1,1]])

# Saída (AGORA linearmente separável - OR)
y = np.array([[0],
              [1],
              [1],
              [1]])

# Seed para reprodutibilidade
np.random.seed(1)

# Inicialização dos pesos
weights = np.random.rand(3,1)

# Taxa de aprendizado (NOVO)
learning_rate = 0.1

# Treinamento
for i in range(10000):

    # Forward
    input_layer = X
    outputs = sigmoid(np.dot(input_layer, weights))

    # Erro
    error = y - outputs

    # Backpropagation
    adjustments = error * sigmoid_derivative(outputs)

    # Atualização com learning rate
    weights += learning_rate * np.dot(input_layer.T, adjustments)

# Resultados
print("Pesos finais:")
print(weights)

print("\nSaída após treinamento:")
print(outputs)