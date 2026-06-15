import torch
import torch.nn as nn
import torch.onnx
import onnx
import onnxruntime as ort

# Define a simple Conv model
class ConvModel(nn.Module):
    def __init__(self):
        super(ConvModel, self).__init__()
        self.conv = nn.Conv2d(in_channels=1, out_channels=1, kernel_size=3)

    def forward(self, x):
        return self.conv(x)

# Instantiate model and dummy input
model = ConvModel()
dummy_input = torch.randn(1, 1, 5, 5)  # NCHW format

# Run once to check output
output = model(dummy_input)
print("PyTorch output shape:", output.shape)

# Export to ONNX
torch.onnx.export(
    model,
    dummy_input,
    "conv.onnx",
    input_names=["input"],
    output_names=["output"],
    opset_version=13,
    dynamic_axes={"input": {0: 1}, "output": {0: 1}}
)

print("ONNX model saved as conv.onnx")

# Optional: verify ONNX model
onnx_model = onnx.load("conv.onnx")
onnx.checker.check_model(onnx_model)
print("ONNX model check passed")

# Run with ONNX Runtime to confirm
ort_session = ort.InferenceSession("conv.onnx")
onnx_output = ort_session.run(None, {"input": dummy_input.numpy()})
print("ONNX Runtime output shape:", onnx_output[0].shape)
