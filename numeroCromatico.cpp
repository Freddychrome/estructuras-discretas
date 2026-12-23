#include <algorithm>
#include <iostream>
#include <vector>

using namespace std;

class GrafoColoracion {
private:
    int numVertices;
    vector<vector<int>> listaAdy;
    vector<int> colores;

    bool esSeguro(int vertice, int c) const {
        for (int vecino : listaAdy[vertice]) {
            if (colores[vecino] == c) {
                return false;
            }
        }
        return true;
    }

    bool resolverIterativo(int limiteColores) {
        fill(colores.begin(), colores.end(), 0);
        int v = 1;

        while (v >= 1 && v <= numVertices) {
            bool asignado = false;

            for (int c = colores[v] + 1; c <= limiteColores; c++) {
                if (esSeguro(v, c)) {
                    colores[v] = c;
                    asignado = true;
                    break;
                }
            }

            if (asignado) {
                v++;
            } else {
                colores[v] = 0;
                v--;
            }
        }

        return v > numVertices;
    }

public:
    GrafoColoracion(int n) : numVertices(n), listaAdy(n + 1), colores(n + 1, 0) {}

    void agregarConexion(int u, int v) {
        listaAdy[u].push_back(v);
        listaAdy[v].push_back(u);
    }

    int calcularNumeroCromatico() {
        for (int k = 1; k <= numVertices; k++) {
            if (resolverIterativo(k)) {
                return k;
            }
        }
        return numVertices;
    }

    void mostrarResultado(int cromatico) const {
        cout << "\nNumero cromatico: " << cromatico << "\n";
        cout << "\nUna coloracion posible:\n";
        for (int i = 1; i <= numVertices; i++) {
            cout << "Vertice " << i << ": color " << colores[i] << "\n";
        }
    }
};

int main() {
    int n, m, origen, destino;

    cout << "Cantidad de vertices (1 a 20): ";
    if (!(cin >> n) || n < 1 || n > 20) {
        cout << "Ingresa una cantidad entre 1 y 20.\n";
        return 0;
    }

    cout << "Cantidad de aristas o flechas: ";
    if (!(cin >> m) || m < 0) {
        cout << "Ingresa una cantidad entera no negativa.\n";
        return 0;
    }

    GrafoColoracion grafo(n);

    cout << "Ingresa los dos vertices de cada conexion.\n";
    cout << "Los vertices se numeran desde 1 hasta " << n << ".\n";

    for (int i = 1; i <= m; i++) {
        cout << "Conexion " << i << ": ";
        if (!(cin >> origen >> destino)) {
            cout << "Debes ingresar dos numeros enteros.\n";
            return 0;
        }

        if (origen < 1 || origen > n || destino < 1 || destino > n) {
            cout << "Vertice fuera del rango.\n";
            return 0;
        }

        if (origen == destino) {
            cout << "No existe una coloracion valida con lazos.\n";
            return 0;
        }

        grafo.agregarConexion(origen, destino);
    }

    int numeroCromatico = grafo.calcularNumeroCromatico();
    grafo.mostrarResultado(numeroCromatico);

    return 0;
}
