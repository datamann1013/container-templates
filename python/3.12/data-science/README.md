# Python 3.12 Data Science

Full data science stack with Jupyter, NumPy, Pandas, scikit-learn, and visualization tools.

## What's Included

### Python Packages
- **Core**: NumPy, Pandas, SciPy
- **Machine Learning**: scikit-learn
- **Visualization**: Matplotlib, Seaborn, Plotly
- **Statistics**: statsmodels
- **Notebooks**: Jupyter, JupyterLab, ipywidgets
- **Data Import**: openpyxl, xlrd (Excel support)

### System Tools
- graphviz (for visualizations)
- OpenBLAS, LAPACK (optimized math libraries)

## VS Code Extensions

- Python + Pylance + Debugger
- Jupyter (notebook support)
- Ruff (linting/formatting)

## Ports

- **8888**: Jupyter Notebook/Lab

## Usage

### Start JupyterLab

```bash
jupyter lab --ip=0.0.0.0 --no-browser
```

### Start Jupyter Notebook

```bash
jupyter notebook --ip=0.0.0.0 --no-browser
```

### VS Code Notebooks

Just create or open a `.ipynb` file - VS Code handles everything.

### Quick Example

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.linear_model import LinearRegression

# Generate sample data
X = np.random.rand(100, 1) * 10
y = 2 * X + 1 + np.random.randn(100, 1)

# Train model
model = LinearRegression()
model.fit(X, y)

# Plot
plt.scatter(X, y, alpha=0.5)
plt.plot(X, model.predict(X), color='red')
plt.title('Linear Regression')
plt.show()
```

## Adding More Packages

For deep learning or specific use cases, extend the image:

```dockerfile
FROM ghcr.io/datamann1013/devcontainer-python:3.12-data-science

USER root
RUN pip install --break-system-packages torch torchvision tensorflow
USER vscode
```
