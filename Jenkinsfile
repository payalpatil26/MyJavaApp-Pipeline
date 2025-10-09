pipeline {
    agent any

    environment {
        // Replace the IMAGE_NAME with your Docker Hub repo (username/repo)
        IMAGE_NAME = "payalpatil26/myjavaapp

/myjavaapp"
    }

    stages {
        stage('Checkout') {
            steps {
                // Jenkins will use the repository you configure in the job
                echo "Checking out source..."
                checkout scm
            }
        }

        stage('Build JAR') {
            steps {
                echo "Building JAR with Maven..."
                sh 'mvn -B -DskipTests clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image..."
                sh 'docker build -t $IMAGE_NAME:${BUILD_NUMBER} .'
                sh 'docker tag $IMAGE_NAME:${BUILD_NUMBER} $IMAGE_NAME:latest || true'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                script {
                    // Ensure you created Docker Hub credentials in Jenkins with id 'docker-hub-credentials'
                    withCredentials([usernamePassword(credentialsId: 'docker-hub-credentials', usernameVariable: 'DOCKERHUB_USER', passwordVariable: 'DOCKERHUB_PASS')]) {
                        sh 'echo $DOCKERHUB_PASS | docker login -u $DOCKERHUB_USER --password-stdin'
                        sh 'docker push $IMAGE_NAME:${BUILD_NUMBER}'
                        sh 'docker push $IMAGE_NAME:latest'
                    }
                }
            }
        }
    }

    post {
        always {
            echo "Cleaning workspace..."
            cleanWs()
        }
    }
}
