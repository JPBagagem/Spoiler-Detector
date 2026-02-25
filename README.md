# Spoiler Detector - MPEI 2024

This project was developed for the **Métodos Probabilísticos Aplicados à Engenharia Informática (MPEI)** course at the University of Aveiro. The goal is to classify movie reviews/comments as "spoilers" or "not spoilers" using various probabilistic methods.

## Overview
A "spoiler" is any information about a movie's plot that could ruin the experience for someone who hasn't seen it yet. This application provides a way to detect such comments automatically.

## Methods Used

### Bloom Filter
The **Bloom Filter** is used to check if a movie title exists in the project's dataset. 
- If the movie is found, the system can use more specific data to check for spoilers.
- If not found, it defaults to the general Naive Bayes classifier.
- Optimized parameters: False Positive Rate (FPR) of 0.001.
- Hash function: Adapted DJB31MA algorithm.

### MinHash
**MinHash** is used for similarity detection between comments.
- **Scenario A**: If the user provides a movie title, MinHash checks if the comment is similar to known spoilers for that specific movie.
- **Scenario B**: If a comment is classified as a spoiler but no title is provided, MinHash attempts to identify the movie by comparing the comment with existing ones in the dataset.

### Naive Bayes
A **Naive Bayes Classifier** serves as the probabilistic backbone for text classification.
- Filters out words with low frequency (< 3 occurrences).
- Uses **Laplace Smoothing** to handle unseen words.
- Implements logs of probabilities to avoid underflow issues with large datasets.

## Project Structure
- `App.m`: Main MATLAB GUI application.
- `SpoilerDetector.m`: Core logic integrating all three methods.
- `BloomFilter/`: Implementation of the Bloom Filter (init, add, contains).
- `MinHash/`: Implementation of MinHash (signatures, shingles, similarity check).
- `NaiveBayes/`: Implementation of the Naive Bayes classifier (training and prediction).
- `data/`: Contains the datasets and movie titles.
- `getJSONData.m`: Utility to read and process JSON review data.

## How to Run
1. Open **MATLAB**.
2. Run the `App.m` script:
   ```matlab
   App
   ```
3. A GUI window will appear. Enter the movie title (optional) and the comment text.
4. Click **"Analisar Comentário"** to see the result.

Alternatively, you can use the command-line function:
```matlab
result = spoilerDetector(movieTitle, commentText)
```

## Dataset
The project uses a simplified version of the [IMDB Review Dataset from Kaggle](https://www.kaggle.com/datasets/ebiswas/imdb-review-dataset). The data was rebalanced to improve spoiler prediction accuracy.

## Authors
- **Tiago Oliveira**
- **José Bagagem**