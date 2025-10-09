pipeline {
    agent any

    environment {
        IMAGE_NAME = "payalpatil26/myjavaapp"
    }

    stages {
        stage('Clone Repository') {
            steps {
                git 'https://github.com/payalpatil26/MyJavaApp-Pipeline.git'
            }
        }

        stage('Build JAR') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME .'
            }
        }

        stage('Push Docker Image') {
            steps {
                withCredentials([string(credentialsId: 'dockerhub-password', variable: 'DOCKER_PASSWORD')]) {
                    sh '''
                    echo $DOCKER_PASSWORD | docker login -u payalpatil26 --password-stdin
                    docker push $IMAGE_NAME
                    '''
                }
            }
        }
    }
}
