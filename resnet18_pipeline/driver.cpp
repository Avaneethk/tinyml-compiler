#include <iostream>
#include <vector>
#include <chrono>
#include <limits>

#include "onnx-mlir/Runtime/OMTensor.h"
#include "onnx-mlir/Runtime/OMTensorList.h"

extern "C" {
    OMTensorList *run_main_graph(OMTensorList *);
}

using Clock = std::chrono::high_resolution_clock;
using MilliSeconds = std::chrono::duration<double, std::milli>;

int main() {

    std::cout << "[INFO] Initializing ResNet-18 Inference Driver...\n";

    //----------------------------------------------------------
    // Create Input Tensor
    //----------------------------------------------------------

    int64_t input_shape[] = {1, 3, 224, 224};
    constexpr int64_t input_rank = 4;

    const size_t total_input_elements = 1 * 3 * 224 * 224;

    std::vector<float> input_data(total_input_elements, 0.5f);

    OMTensor *input_tensor =
        omTensorCreate(input_data.data(),
                       input_shape,
                       input_rank,
                       ONNX_TYPE_FLOAT);

    if (!input_tensor) {
        std::cerr << "[ERROR] Failed to create input tensor.\n";
        return 1;
    }

    //----------------------------------------------------------
    // Print Tensor Information
    //----------------------------------------------------------

    const int64_t *shape = omTensorGetShape(input_tensor);
    const int64_t *strides = omTensorGetStrides(input_tensor);

    std::cout << "Rank: " << omTensorGetRank(input_tensor) << "\n";

    std::cout << "Shape: ";
    for (int i = 0; i < input_rank; i++)
        std::cout << shape[i] << " ";
    std::cout << "\n";

    std::cout << "Strides: ";
    for (int i = 0; i < input_rank; i++)
        std::cout << strides[i] << " ";
    std::cout << "\n";

    std::cout << "Data ptr      : "
              << omTensorGetDataPtr(input_tensor) << "\n";

    std::cout << "Allocated ptr : "
              << omTensorGetAllocatedPtr(input_tensor) << "\n";

    //----------------------------------------------------------
    // Create Input List
    //----------------------------------------------------------

    OMTensor *input_array[] = {input_tensor};
    OMTensorList *input_list = omTensorListCreate(input_array, 1);

    //----------------------------------------------------------
    // Warmup
    //----------------------------------------------------------

    std::cout << "[INFO] Warmup inference...\n";

    OMTensorList *warmup_output = run_main_graph(input_list);

    if (!warmup_output) {
        std::cerr << "[ERROR] Warmup inference failed.\n";
        omTensorListDestroy(input_list);
        return 1;
    }

    omTensorListDestroy(warmup_output);

    //----------------------------------------------------------
    // Benchmark
    //----------------------------------------------------------

    constexpr int NUM_RUNS = 100;

    double total_time = 0.0;
    double min_time = std::numeric_limits<double>::max();
    double max_time = 0.0;

    OMTensorList *last_output = nullptr;

    std::cout << "[INFO] Running benchmark (" << NUM_RUNS
              << " iterations)...\n";

    for (int i = 0; i < NUM_RUNS; i++) {

        auto start = Clock::now();

        OMTensorList *output = run_main_graph(input_list);

        auto end = Clock::now();

        if (!output) {
            std::cerr << "[ERROR] Inference failed at iteration "
                      << i << "\n";
            omTensorListDestroy(input_list);
            return 1;
        }

        double elapsed =
            MilliSeconds(end - start).count();

        total_time += elapsed;

        if (elapsed < min_time)
            min_time = elapsed;

        if (elapsed > max_time)
            max_time = elapsed;

        if (last_output)
            omTensorListDestroy(last_output);

        last_output = output;
    }

    //----------------------------------------------------------
    // Statistics
    //----------------------------------------------------------

    double avg_time = total_time / NUM_RUNS;
    double throughput = 1000.0 / avg_time;

    std::cout << "\n=====================================\n";
    std::cout << "Inference Benchmark Results\n";
    std::cout << "=====================================\n";
    std::cout << "Iterations        : " << NUM_RUNS << "\n";
    std::cout << "Average latency   : " << avg_time << " ms\n";
    std::cout << "Minimum latency   : " << min_time << " ms\n";
    std::cout << "Maximum latency   : " << max_time << " ms\n";
    std::cout << "Throughput        : "
              << throughput << " inf/sec\n";
    std::cout << "=====================================\n";

    //----------------------------------------------------------
    // Print Sample Output
    //----------------------------------------------------------

    if (last_output) {

        int output_count = omTensorListGetSize(last_output);

        std::cout << "\nOutput tensors: "
                  << output_count << "\n";

        if (output_count > 0) {

            OMTensor *output_tensor =
                omTensorListGetOmtByIndex(last_output, 0);

            float *predictions =
                static_cast<float *>(omTensorGetDataPtr(output_tensor));

            std::cout << "\nSample logits:\n";

            for (int i = 0; i < 5; i++) {
                std::cout << "Class "
                          << i
                          << " : "
                          << predictions[i]
                          << "\n";
            }
        }
    }

    //----------------------------------------------------------
    // Cleanup
    //----------------------------------------------------------

    omTensorListDestroy(last_output);
    omTensorListDestroy(input_list);

    std::cout << "\n[INFO] Driver execution completed successfully.\n";

    return 0;
}