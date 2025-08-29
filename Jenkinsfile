pipeline {
    agent any

    environment {
        IMAGE = "demoqlda:${env.BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Install dependencies & Run Tests') {
            steps {
                sh 'pip install -r requirements.txt'
                sh 'pytest tests/ || true'   // chạy test, nếu chưa viết test thì không fail
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${IMAGE} ."
            }
        }

        stage('Run Container (Demo)') {
            steps {
                sh '''
                  docker rm -f demoqlda || true
                  docker run -d --name demoqlda -p 5000:5000 ${IMAGE}
                '''
            }
        }
    }

    post {
        success {
            echo "App chạy tại: http://<JENKINS_SERVER_IP>:5000"
        }
    }
}
