import torch
import torchvision.models as models

model = models.resnet18(weights=models.ResNet18_Weights.DEFAULT).eval()
dummy_input = torch.randn(1, 3, 224, 224)
torch.onnx.export(
    model, 
    dummy_input, 
    "resnet18.onnx", 
    export_params=True, 
    opset_version=11,
    do_constant_folding=True
)
print("Fresh resnet18.onnx successfully generated!")