# MultilayerPerceptron-FPGA
FPGA Multilayer Perceptron (MLP)  
EE454 Final Project, Fall 2026  
Alex Chen, Phong Nguyen, Shreya Nair

## How the Python model works

`python/MLP.py` trains a tiny neural network to recognize handwritten digits 0-9, then prints the weights it learned so we can put it into hardware.

### The network's shape [64 -> 8 -> 10]

- **64 inputs:** each image is 8*8 pixels = 64 numbers
- **8 hidden neurons:** the "thinking" layer in the middle
- **10 outputs:** one score per digit, the answer = digit with highest score

### Program output meaning

**1. Training (`Epoch 1` ... `Epoch 30`)**  
The network practices on the training images 30 times. The loss represents  
how wrong it is, and it drops after training 30 times, so the model is learning.  

**2. Float accuracy (88.89%)**  
The model is tested on images it has never seen, and it gets ~89/100 correct.

**3. Parameters**  
Given in first FLOAT32, then simplified into whole number values in INT8 (used for Verilog)  
- W1_q: importance (weight) of each pixel to each hidden neuron [512 (64*8)]
- b1_q: starting value added to each hidden neuron [8 (# of hidden neurons)]
- W2_q: importance of each hidden neuron to each digit [80 (8*10)]
- b2_q: starting value added to each digit's score [10 (# of digits)]
- SCALE_W1 & SCALE_W2: how to convert whole numbers back to decimals

**4. Quantized Accuracy (87.22%)**  
Accuracy using the whole number values.

## Phase 1: MLP in Verilog

Hardware takes in image one pixel at a time and outputs predicted digit (0-9)   
Does the same whole number math done as `python/MLP.py`  

### Files
- `phase1/src/mlp.v`: the MLP module
- `phase1/tb/tb_mlp.v`: the testbench

### How it works
1. `IDLE`: wait for an image
2. `LAYER1`: multiply the 64 pixels by their weights
3. `BIAS1`: add bias, turn negatives into 0, shrink to 8 bits
4. `LAYER2`: multiply the 8 hidden values by their weights
5. `BIAS2`: add bias to the 10 digit scores
6. `SELECT`: select the highest score
7. `FINISH`: output the answer
All of this takes 76 clock ticks per image.

### Results
5 test images, with results that are compared against the results of `python/MLP.py`

![waveform](phase1/sim/waveform.png)
