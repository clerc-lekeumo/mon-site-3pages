pipeline {
  agent any
  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }
    stage('Build Docker image') {
      steps {
        script {
          docker.build("mon-site-3pages:${env.BUILD_NUMBER}")
        }
      }
    }
    stage('Run container') {
      steps {
        sh """
          docker rm -f mon-site-3pages || true
          docker run -d --name mon-site-3pages -p 8081:80 mon-site-3pages:${env.BUILD_NUMBER}
        """
      }
    }
  }
}
