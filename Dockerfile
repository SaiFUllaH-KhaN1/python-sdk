# Use an official Python runtime as a parent image
FROM python:3.13-slim

# Set the working directory in the container
WORKDIR /app

# Install system dependencies if needed (e.g., for audio libraries)
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy the requirements file into the container
COPY requirements.txt /app/

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the current directory contents into the container at /app
COPY gemini_live.py main.py /app/
COPY frontend /app/frontend

# Run main.py when the container launches
ENTRYPOINT exec uvicorn main:app --host 0.0.0.0 --port "${PORT:-1000}"
