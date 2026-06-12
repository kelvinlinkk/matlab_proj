# 程式碼新增說明 (Code Explanation)

這份文件說明了在這次作業中所新增的程式碼行數以及它們的具體功用。為了符合「初學者友善」及「簡潔直白」的要求，程式碼使用了標準且常見的 MATLAB 語法。

---

## 1. `load_set.m`

**新增的程式碼：**
```matlab
num_images = end_ID - begin_ID + 1;
G = zeros(vec_length, num_images);
for i = begin_ID:end_ID
    G(:, i - begin_ID + 1) = load_img(i);
end
```

**功用說明：**
- `num_images = end_ID - begin_ID + 1;`：計算需要讀取的影像總數。
- `G = zeros(vec_length, num_images);`：這是一個非常好的習慣！在迴圈開始前先使用 `zeros` 預先配置 (Preallocate) 記憶體空間，能大幅提升 MATLAB 的執行效能。
- `for i = begin_ID:end_ID`：直接讓 `i` 從起始 ID 跑到結束 ID，寫法比從 1 開始計算更直觀、更不容易算錯影像的 ID。
- `G(:, i - begin_ID + 1) = load_img(i);`：呼叫已經寫好的 `load_img` 函數讀取影像向量，並存入矩陣 `G` 對應的行 (Column) 中。

---

## 2. `comp_eig.m`

**新增的程式碼：**
```matlab
R = G' * G;
[u, D] = eig(R);
[~, sort_idx] = sort(diag(D), 'descend');
u = u(:, sort_idx);
v = G * u;
v = v ./ vecnorm(v);
k = max(1, round(p * size(v, 2)));
ht = v(:, 1:k)' * G;
```

**功用說明：**
- `R = G' * G;`：計算相關矩陣 (Correlation Matrix)。
- `[u, D] = eig(R);`：利用 `eig` 函數計算出特徵向量 `u` 與特徵值對角矩陣 `D`。
- `[~, sort_idx] = sort(diag(D), 'descend');` 與 `u = u(:, sort_idx);`：因為 `eig` 算出來的特徵向量不一定會按照大小排序，這兩行將它們依照特徵值由大到小進行重新排列，確保我們優先取用到最重要的特徵。
- `v = G * u;`：利用較節省運算資源的方式算出左奇異向量 (Left singular vectors)。
- `v = v ./ vecnorm(v);`：使用 MATLAB 內建的 `vecnorm` 一次性將矩陣 `v` 的每一個行向量進行標準化 (Normalize)，這樣的寫法比使用 `for` 迴圈更簡潔且執行速度更快。
- `k = max(1, round(p * size(v, 2)));`：根據設定的百分比 `p`，算出我們要保留的特徵向量數量 `k`（最少保留 1 個）。
- `ht = v(:, 1:k)' * G;`：將原始資料投影到我們計算出來的特徵空間 (Eigenspace) 上，得到係數向量。

---

## 3. `min_norm.m`

**新增的程式碼：**
```matlab
k = size(ht, 1);
hT = v(:, 1:k)' * I;
distances = sum((ht - hT).^2, 1);
[norm_val, det_img_idx] = min(distances);
norm_val = sqrt(norm_val);
```

**功用說明：**
- `k = size(ht, 1);`：取得訓練資料在特徵空間上的維度。
- `hT = v(:, 1:k)' * I;`：將測試影像 `I` 同樣投影到特徵空間上。
- `distances = sum((ht - hT).^2, 1);`：這行使用了 MATLAB 非常強大的**隱式展開 (Implicit Expansion)** 功能。它會自動將單一測試影像的向量 `hT` 與訓練集的所有向量 `ht` 計算歐式距離的平方和。相比於舊版常用的 `repmat`，這樣的寫法更簡短、更容易看懂，且效能極佳。
- `[norm_val, det_img_idx] = min(distances);`：找出距離最短（最相似）的那張影像，並取得它的距離值以及索引值。
- `norm_val = sqrt(norm_val);`：將剛剛算出的距離平方開根號，得到真正的歐式距離值。
