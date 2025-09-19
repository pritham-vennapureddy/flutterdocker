# Use Ubuntu as the base image
FROM ubuntu:20.04

# Disable interactive prompts during package install
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    openjdk-11-jdk \
    && rm -rf /var/lib/apt/lists/*

# Set Flutter environment variables
ENV FLUTTER_HOME=/usr/local/flutter
ENV PATH="$FLUTTER_HOME/bin:$PATH"

# Clone Flutter SDK (stable branch)
RUN git clone https://github.com/flutter/flutter.git -b stable $FLUTTER_HOME

# Enable Flutter web support
RUN flutter config --enable-web

# Pre-download Flutter dependencies (speeds up build)
RUN flutter precache

# Set working directory inside container
WORKDIR /app

# Copy pubspec first (for caching dependencies)
COPY pubspec.* ./

# Get dependencies
RUN flutter pub get

# Copy the rest of the project
COPY . .

# Build the Flutter web app
RUN flutter build web

# Expose port 8080
EXPOSE 8080

# Run the app using Flutter's built-in web server
CMD ["flutter", "run", "-d", "web-server", "--web-port=8080", "--web-hostname=0.0.0.0"]
