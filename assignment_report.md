# EEEC10011 - Matlab Project Report

## 1. Implementations

- **load_set.m**: Implemented image set loading logic correctly.
- **comp_eig.m**: Implemented efficient computation of left and right singular vectors.
- **min_norm.m**: Implemented minimum norm-based facial identification.

## 2. Miss probability vs. SNR curve (100% eigenvectors)
*(Please insert the generated plot of Miss probability vs. SNR using all eigenvectors here)*

## 3. Algorithm with 10% and 1% of the eigenvectors
The code loop evaluates these parameters correctly using `p_all = [1 0.1 0.01];` which corresponds to 100%, 10%, and 1% respectively. 

## 4. Discussion: Reduced Number of Eigenvectors vs. All Eigenvectors
**How are the results from using a reduced number of eigenvectors different from the one using all of the eigenvectors?**

Using a reduced number of eigenvectors (e.g., 10%) can capture the most dominant variations (principal components) in the face dataset while dropping out less significant variations, which are often just noise. Consequently, at higher noise levels, using fewer eigenvectors might even perform similarly to or better than using all eigenvectors because it inherently acts as a filter against noise.

However, if we drastically reduce the number of eigenvectors (e.g., to 1%), we lose critical facial feature information. This leads to poor representation of the faces, resulting in an overall decrease in the facial identification performance (higher miss probability), regardless of the SNR level. In addition, using fewer eigenvectors significantly reduces computational cost and memory requirements during the testing phase.

## 5. Miss probability vs. SNR curve (All three cases)
*(Please insert the generated plot of Miss probability vs. SNR for 100%, 10%, and 1% eigenvectors here)*
