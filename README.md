# Homomorphic-Image-Encryption-with-Goldwasser-Micali-in-MATLAB
Goldwasser-Micali homomorphic encryption for secure image processing, ensuring privacy while enabling arithmetic operations on encrypted data.


This repository contains a MATLAB implementation of Homomorphic Encryption for secure image processing using the Goldwasser-Micali (GM) cryptosystem. The project demonstrates how privacy can be preserved in sensitive applications like medical imaging and personal photo storage while still allowing basic computations on encrypted data.

# 🔑 Overview

Homomorphic encryption enables computations directly on encrypted data without requiring decryption. The Goldwasser-Micali scheme, known for its probabilistic structure, ensures that image data remains protected while operations like addition (XOR) are possible on ciphertexts. This implementation showcases how image encryption, encrypted operations, and decryption work in practice.

# 🖼️ Features

- Image Encryption: Converts images into secure ciphertexts using the GM algorithm.
- Arithmetic on Encrypted Images: Performs homomorphic operations such as XOR to simulate blending or filtering securely.
- Decryption & Verification: Recovers processed images and validates accuracy against the originals.
- Security Metrics: Includes histogram analysis, Shannon entropy, NPCR, and UACI evaluations to prove robustness against statistical and differential attacks.

# ⚙️ Methodology

- Key Generation – Generate large prime numbers p and q, compute modulus N, and define encryption parameters.
- Encryption – Each image pixel (bitwise) is encrypted using probabilistic GM encryption.
- Operations – Apply arithmetic directly on ciphertexts without decryption.
- Decryption – Use the private key to recover meaningful results while verifying integrity.
- Analysis – Perform pixel correlation, entropy measurement, and histogram distribution checks to validate security.

# 🧪 Experimental Setup

The MATLAB code has been tested on:
- OS: Windows 64-bit
- CPU: Intel Core i7 (13th Gen)
- RAM: 8 GB
- Test images such as Lena, Cameraman, Barbara were encrypted, processed, and successfully decrypted with minimal correlation between plain and encrypted data, demonstrating strong privacy protection.

# 📊 Results

- Shannon Entropy values approach ideal randomness.
- NPCR values > 99.6% confirm resistance to differential attacks.
- UACI values ≈ 33% indicate significant intensity variations.

# 🚀 Applications

- Medical Imaging – Secure patient data sharing.
- Cloud Storage – Privacy-preserving image storage.
- Personal Security – Prevent unauthorized access to private photos.

# 📂 Repository Structure

- /src → MATLAB implementation files
- /images → Sample test images
- /results → Encrypted, decrypted outputs & evaluation metrics
