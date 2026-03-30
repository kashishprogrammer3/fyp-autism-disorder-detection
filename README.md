# Early Autism Detection through Deep Learning (Autilyze)

##  Overview

Autism Spectrum Disorder (ASD) is a neurodevelopmental condition that affects communication, behavior, and social interaction. Early detection plays a crucial role in improving long-term outcomes for children.

This project presents an **AI-powered early screening system** that uses **deep learning and machine learning techniques** to detect autism traits through:

* Facial expression analysis
* Eye-tracking scan-path analysis

The system is integrated into a **mobile application**, making it accessible, affordable, and scalable for real-world use.

---

##  Objectives

* Analyze existing AI techniques for autism detection
* Build models using **facial images and eye-tracking data**
* Develop a **multimodal detection system**
* Evaluate performance using accuracy, precision, recall, and F1-score
* Deploy the solution in a **mobile application**

---

##  Methodology

###  Data Collection

* Facial Image Dataset (Autism vs Non-Autism) (~3100 images)
* Eye-Tracking Scan-path Dataset (~200 samples)

###  Preprocessing

* Image resizing and normalization
* Feature extraction for eye-tracking data

###  Model Development

* **CNN (ResNet50)** for facial expression analysis
* **ANN with LBP & GLCM features** for eye-tracking analysis

###  Evaluation

* Accuracy
* Precision & Recall
* Confusion Matrix
* Cross-validation

---

##  Results

*  Facial Model (ResNet50 CNN)

  * Accuracy: **91%**
  * Precision: 0.90
  * Recall: 0.92

*  Eye-Tracking Model (ANN + LBP + GLCM)

  * Accuracy: **70.4% (Cross-validation)**

 Insight: Deep learning provides higher accuracy, while traditional feature-based models are more computationally efficient.

---

## Mobile Application

The system is integrated into a Flutter-based mobile app that:

* Accepts user input (image/data)
* Sends data to backend model
* Displays prediction (ASD / Non-ASD)

✔ Designed for **real-time, low-resource environments**
✔ Focus on accessibility and ease of use

---

## Technologies Used

### Programming & Frameworks

* Python
* Flutter
* Flask / Backend API

### AI & ML

* TensorFlow / Keras
* CNN (ResNet50)
* ANN

### Data Processing

* OpenCV
* NumPy
* LBP (Local Binary Patterns)
* GLCM (Gray-Level Co-occurrence Matrix)

---

##  Significance

* Enables **early screening of ASD**
* Reduces dependency on expensive diagnostic tools
* Scalable for **low-resource communities**
* Non-invasive and cost-effective solution

---

##  Sustainable Development Goals (SDGs)

* **SDG 3: Good Health and Well-Being**

  * Promotes early diagnosis and intervention

* **SDG 10: Reduced Inequalities**

  * Makes autism screening accessible in underserved regions

---

##  Limitations

* Limited eye-tracking dataset
* No clinical validation yet
* Model generalization needs improvement
* Hardware/GPU constraints

---

##  Future Work

* Expand dataset diversity
* Include speech/audio analysis
* Improve real-time performance
* Integrate with healthcare systems
* Conduct clinical testing

---

##  Team

* **Kashish Bai (Group Leader)**
* Abdul Haseeb
* Aziz Ahmed

**Supervisor:** Dr. Ahsan Ansari

---

##  Project Files

*  Mobile App (Flutter)
*  AI Models (Python)
*  Datasets & Processing
*  Thesis & Documentation

---

##  Conclusion

This project demonstrates how **Artificial Intelligence can transform healthcare accessibility** by providing an efficient, affordable, and scalable solution for early autism detection. By combining deep learning with mobile technology, it bridges the gap between advanced diagnostics and real-world usability.

---

## Acknowledgment

We welcome feedback, suggestions, and collaboration opportunities to further improve this work.
