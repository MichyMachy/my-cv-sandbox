# Step 1: Use an official Python runtime as a parent image
FROM python:3.12.4-slim

# Step 2: Install system dependencies required for OpenCV
RUN apt-get update && apt-get install -y \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Step 3: Set the working directory inside the container
WORKDIR /app

# Step 4: Copy the requirements file into the container
COPY requirements.txt .

# Step 5: Install the Python packages
RUN pip install --no-cache-dir -r requirements.txt

# Step 6: Expose the port Jupyter runs on
EXPOSE 8888

# Step 7: Command to run Jupyter Lab when the container starts
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]