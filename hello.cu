#include <stdio.h>

__global__ void hello_cuda() {
    printf("Hello from thread %d\n", threadIdx.x);
}

int main() {
    hello_cuda<<<1, 10>>>();
    cudaDeviceSynchronize();
    return 0;
}
