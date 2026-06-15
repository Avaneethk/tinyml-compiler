#include "onnx-mlir/Runtime/OMTensor.h"
#include "onnx-mlir/Runtime/OMTensorList.h"

// Adjust this symbol name to match your generated function
extern OMTensorList* run_main_graph(OMTensorList*);

int main() {
    // Input tensor [1,1,5,5]
    int64_t inShape[] = {1, 1, 5, 5};
    float inData[25] = {0}; // dummy data
    OMTensor* input = omTensorCreate(inData, inShape, 4, ONNX_TYPE_FLOAT);

    // Weight tensor [1,1,3,3]
    int64_t wShape[] = {1, 1, 3, 3};
    float wData[9] = {1,0,0,0,1,0,0,0,1}; // simple identity-like kernel
    OMTensor* weight = omTensorCreate(wData, wShape, 4, ONNX_TYPE_FLOAT);

    // Bias tensor [1]
    int64_t bShape[] = {1};
    float bData[1] = {0};
    OMTensor* bias = omTensorCreate(bData, bShape, 1, ONNX_TYPE_FLOAT);

    // Wrap all inputs in a list
    OMTensor* arr[3] = {input, weight, bias};
    OMTensorList* inputs = omTensorListCreate(arr, 3);

    // Call the model
    OMTensorList* outputs = run_main_graph(inputs);

    // Get number of output tensors
    int size = omTensorListGetSize(outputs);
    printf("Number of outputs: %d\n", size);

    // Extract first output tensor by index
    OMTensor* out = omTensorListGetOmtByIndex(outputs, 0);
    float* data = (float*)omTensorGetDataPtr(out);

    // Print first element of output [1,1,3,3]
    printf("Output[0] = %f\n", data[0]);

    return 0;
}
