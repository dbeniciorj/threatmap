pipeline {
  agent any

  options {
    timestamps()
    disableConcurrentBuilds()
  }

  stages {
    stage('Dump infra confs') {
      steps {
        sh '''
          echo "== TODO: TO BE REPLACED BY REAL YAML/JSON/TF DUMP =="
          set -euo pipefail

          echo "== Threatmap version =="
          threatmap --version || python -m threatmap --version

          echo "== Mounted example files =="
          ls -la /tmp/tmexamples/cloudformation
        '''
      }
    }

    stage('Run Threatmap Report') {
      steps {
        sh '''
          set -euo pipefail
          threatmap scan /tmp/tmexamples/cloudformation --format html --output threatmap-report.html  
          threatmap scan /tmp/tmexamples/cloudformation --format sarif --output threatmap-report.sarif
          
          # And now... with the GATE 
          threatmap scan /tmp/tmexamples/cloudformation --fail-on HIGH   | tee threatmap-summary.md
        '''
      }
    }
  }

  post {
    always {
      archiveArtifacts artifacts: 'threatmap-report.html', fingerprint: true
      archiveArtifacts artifacts: 'threatmap-report.sarif', fingerprint: true
      archiveArtifacts artifacts: 'threatmap-summary.md', fingerprint: true
    }
  }
}