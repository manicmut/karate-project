pipeline {
    agent any

    parameters {
        choice(name: 'ENV', choices: ['dev', 'staging', 'prod'], description: 'Target environment')
        choice(name: 'BROWSER', choices: ['chrome', 'firefox'], description: 'Browser for UI tests')
        choice(name: 'TEST_SUITE', choices: ['all', 'api', 'ui'], description: 'Test suite to run')
    }

    environment {
        JAVA_HOME = 'C:\\Program Files\\Java\\jdk-21'
        MAVEN_HOME = 'C:\\apache-maven-3.9.16'
        PATH = "${JAVA_HOME}\\bin;${MAVEN_HOME}\\bin;${env.PATH}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Run Tests') {
            steps {
                script {
                    def runnerClass = params.TEST_SUITE == 'api' ? 'com.mycompany.api.ApiRunner'
                                    : params.TEST_SUITE == 'ui' ? 'com.mycompany.ui.UiRunner'
                                    : 'com.mycompany.TestRunner'

                    bat """
                        mvn test ^
                        -Dkarate.env=${params.ENV} ^
                        -Dbrowser=${params.BROWSER} ^
                        -Dtest=${runnerClass} ^
                        -Dfile.encoding=UTF-8
                    """
                }
            }
        }
    }

    post {
        always {
            junit '**/target/surefire-reports/*.xml'
            archiveArtifacts artifacts: 'target/karate-reports/**', allowEmptyArchive: true
        }
        success {
            echo "Tests passed for ENV=${params.ENV} BROWSER=${params.BROWSER}"
        }
        failure {
            echo "Tests FAILED for ENV=${params.ENV} BROWSER=${params.BROWSER}"
        }
    }
}
