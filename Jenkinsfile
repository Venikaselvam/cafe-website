pipeline {
    agent any

    stages {
        stage('Step 1: Get Code from GitHub') {
            steps {
                // Unga unique credential ID sariyaa irukanum
                git credentialsId: 'fe009e42-daf8-4b68-ad3f-7cf37274b4c2', url: 'https://github.com/Venika/cafe-website.git'
            }
        }

        stage('Step 2: Build Docker Image') {
            steps {
                sh 'docker build -t cafe-app-image .'
            }
        }

        stage('Step 3: Deploy to Production') {
            steps {
                // Docker-compose unga server-la kandippa irukanum
                sh 'docker-compose down || true'
                sh 'docker-compose up -d --build'
            }
        }
    }
}