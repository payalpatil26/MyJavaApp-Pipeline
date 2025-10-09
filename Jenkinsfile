pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "payalpatil26/myjavaapp"   // Docker Hub repo name
    }

    stages {
        stage('Checkout') {
            steps {
                // Checkout from main branch
                git branch: 'main', url: 'https://github.com/payalpatil26/MyJavaApp-Pipeline.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    // Windows Jenkins agent command
                    bat 'docker build -t %DOCKER_IMAGE%:latest .'
                }
            }
        }

        stage('Push to Docker Hub') {
            steps {
                script {
                    withCredentials([usernamePassword(
                        credentialsId: 'dockerhub-creds', 
                        usernameVariable: 'DOCKER_USER', 
                        passwordVariable: 'DOCKER_PASS')]) {
                        
                        bat '''
                        docker login -u %DOCKER_USER% -p %DOCKER_PASS%
                        docker push %DOCKER_IMAGE%:latest
                        '''
                    }
                }
            }
        }
    } // <-- Close stages

    post {
        success {
            echo '✅ Docker image built and pushed successfully!'
        }
        failure {
            echo '❌ Build failed!'
        }
    }
} // <-- Close pipeline
