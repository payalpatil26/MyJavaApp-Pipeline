pipeline {
    agent any

    environment {
        IMAGE_NAME = "payalpatil26/myjavaapp"
    }

    stages {
        stage('Build JAR') {
            steps {
                echo "Building Java Application..."
                bat 'mvn clean package -DskipTests'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image..."
                bat 'docker build -t %IMAGE_NAME% .'
            }
        }

        stage('Push Docker Image') {
            steps {
                echo "Pushing Docker image to DockerHub..."
                withCredentials([string(credentialsId: 'dockerhub-password', variable: 'DOCKER_PASSWORD')]) {
                    bat '''
                    echo %DOCKER_PASSWORD% | docker login -u payalpatil26 --password-stdin
                    docker push %IMAGE_NAME%
                    '''
                }
            }
        }
    }
}
