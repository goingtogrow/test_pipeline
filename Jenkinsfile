pipeline {
    agent { label 'jenkins_slave' }  // выполняем сборку на ноде, где есть Docker

    environment {
        IMAGE_NAME = "test-pipeline-app"
        TAG = "latest"
    }

    stages {
        stage('Checkout') {
            steps {
                echo "📦 Клонируем репозиторий test_pipeline..."
                git branch: 'main', url: 'https://github.com/goingtogrow/test_pipeline.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "🐳 Собираем Docker-образ..."
                sh 'docker build -t $IMAGE_NAME:$TAG .'
            }
        }

        stage('Test Container') {
            steps {
                echo "🧪 Проверяем, что контейнер запускается..."
                sh '''
                    docker run -d --name test_node -p 3000:3000 $IMAGE_NAME:$TAG
                    sleep 5
                    curl -f http://localhost:3000
                    docker rm -f test_node
                '''
            }
        }

        stage('Push to Docker Hub') {
            when { expression { return false } } // выключим пока
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh '''
                        echo $PASS | docker login -u $USER --password-stdin
                        docker tag $IMAGE_NAME:$TAG $USER/$IMAGE_NAME:$TAG
                        docker push $USER/$IMAGE_NAME:$TAG
                    '''
                }
            }
        }
    }

    post {
        always {
            echo "🧹 Чистим временные контейнеры и образы..."
            sh 'docker system prune -f'
        }
    }
}
