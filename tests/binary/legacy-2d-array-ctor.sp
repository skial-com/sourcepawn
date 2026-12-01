#include <shell>

// Compiled by a compiler from before 02e6d45bc, which built multi-dimensional
// arrays with IDXADDR + STOR.I.A. The VM must still load and run it.

int g_grid[3][4];
char g_names[3][8] = {"alpha", "beta", "gamma"};
int g_cube[2][3][4];
float g_vecs[2][3] = {{1.0, 2.0, 3.0}, {4.0, 5.0, 6.0}};

int SumLocal(int k) {
    int a[4][5];
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 5; j++)
            a[i][j] = i * 10 + j + k;
    int sum = 0;
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 5; j++)
            sum += a[i][j];
    return sum;
}

int RowLast(const int row[4]) {
    return row[3];
}

public void main() {
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 4; j++)
            g_grid[i][j] = i * 4 + j;
    printnum(g_grid[2][3]);
    printnum(RowLast(g_grid[1]));

    for (int i = 0; i < 3; i++)
        print(g_names[i]), print("\n");

    g_cube[1][2][3] = 42;
    printnum(g_cube[1][2][3]);
    printnum(g_cube[0][0][0]);

    printfloat(g_vecs[1][2]);

    printnum(SumLocal(0));
    printnum(SumLocal(1));

    char local_names[2][6] = {"one", "two"};
    print(local_names[1]), print("\n");

    int[][] dyn = new int[3][2];
    dyn[2][1] = 7;
    printnum(dyn[2][1]);
}
