# DevOps Success App 🚀

This is a simple Node.js application that prints a success message. It is fully containerized with Docker and ready for automated deployment using GitHub Actions.

---

## 🛠 How to Run the App Locally

### 1. Basic Setup
Run these commands if you have Node.js installed on your computer:
*   `npm install` — This downloads the "tools" (dependencies) the app needs to work.
*   `npm start` — This starts the application.
*   **Check it:** Open your browser and go to `http://localhost:4545`.

### 2. Running with Docker (Recommended)
Docker puts the app in a "container" so it runs the same way on every computer.
*   `docker compose up -d` — This builds the app and starts it in the background.
*   **Check it:** Go to `http://localhost:4545`.
*   `docker compose down` — This stops and removes the app container.

---

## 🤖 How the CI/CD Pipeline Works (Automation)

CI/CD stands for **Continuous Integration & Continuous Deployment**. It means whenever you change the code, the server updates itself automatically.

### Step 1: Push Code to GitHub
When you upload your code to GitHub, it "triggers" a helper called **GitHub Actions**.

### Step 2: GitHub Actions Workflow
The file in `.github/workflows/deploy.yml` acts as a set of instructions for GitHub:
1.  **Build & Push:** GitHub builds your Docker image and uploads it to **Docker Hub**.
2.  **Connect to Server:** GitHub uses a secure "digital key" (SSH) to log into your remote server.
3.  **Pull Changes:** It downloads the updated `docker-compose.yml` and pulls the fresh image from Docker Hub.
4.  **Restart App:** It restarts the container using the new image.

---

## 🔑 Setup Instructions for the Pipeline

To make the automation work, you need to tell GitHub where your server is and give it the keys.

### 1. Add "Secrets" to GitHub
Go to your GitHub Repository > **Settings** > **Secrets and variables** > **Actions** and add these five things:
*   `SERVER_HOST`: Your server's address (like an IP address).
*   `SERVER_USER`: Your login name for the server (e.g., `ubuntu`).
*   `SSH_PRIVATE_KEY`: Your private digital key that allows access to the server.
*   `DOCKERHUB_USERNAME`: Your Docker Hub username (`fesconoc`).
*   `DOCKERHUB_TOKEN`: Your Docker Hub Access Token (generated in Docker Hub settings).

### 2. Update the Folder Path
In the file `.github/workflows/deploy.yml`, find the line that says `cd /path/to/your/app` and change it to the actual folder location on your server.

---

## 📂 File Explanations (For the curious)
*   `index.js`: The "brain" of the app. It contains the message it prints.
*   `Dockerfile`: The "recipe" for creating the Docker container.
*   `docker-compose.yml`: The "manager" that tells Docker how to run the container.
*   `.gitignore`: Tells Git to ignore "junk" files (like large folders) that shouldn't be on GitHub.
*   `.dockerignore`: Tells Docker to ignore those same files during the build to save time.
*   `package.json`: A list of the app's name, version, and required tools.
