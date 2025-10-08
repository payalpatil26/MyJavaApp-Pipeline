# MyJavaApp (Ready-made)

This is a simple Java Maven application prepared for the Jenkins + Docker practical.
It includes:
- `src/main/java/App.java` : Simple program which prints a message.
- `pom.xml` : Maven configuration.
- `Dockerfile` : Builds a Docker image containing the JAR.
- `Jenkinsfile` : Declarative Jenkins pipeline to build, dockerize, and push image to Docker Hub.

## How to use

1. Build locally:
   ```
   mvn clean package
   java -jar target/MyJavaApp-1.0-SNAPSHOT.jar
   ```

2. Docker build locally (optional test):
   ```
   docker build -t myjavaapp:test .
   docker run --rm myjavaapp:test
   ```

3. Push to GitHub:
   - Initialize git, commit files and push to a repo.
   - Example:
     ```
     git init
     git add .
     git commit -m "Initial commit - MyJavaApp Pipeline"
     git branch -M main
     git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
     git push -u origin main
     ```

4. Jenkins:
   - Create credentials in Jenkins (Credentials → System → Global) with ID `docker-hub-credentials` (username/password).
   - Create a new Pipeline job and configure it to use this Git repository (Pipeline script from SCM).
   - Alternatively, use Multibranch Pipeline or GitHub Organization scan.
   - Replace `IMAGE_NAME` in `Jenkinsfile` with your Docker Hub repo `username/repo`.

5. Pull & Run on another machine:
   ```
   docker pull yourdockerhubusername/myjavaapp:latest
   docker run --name myjavaapp -d yourdockerhubusername/myjavaapp:latest
   docker logs -f myjavaapp
   ```

## Notes
- Update `IMAGE_NAME` in `Jenkinsfile` before running the pipeline.
- Jenkins server must have Docker installed and permissions to run Docker (often run Jenkins as a user in the docker group or configure a Docker agent).
