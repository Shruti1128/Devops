job "hello" {
  datacenters = ["dc1"]
  type = "service"

  group "hello-group" {
    count = 1

    task "hello-task" {
      driver = "docker"

      config {
        image = "shruti1128/devops-intern-final:latest"
        port_map {
          http = 8000
        }
      }

      resources {
        cpu    = 100 # MHz
        memory = 128 # MB
        network {
          port "http" {}
        }
      }

      restart {
        attempts = 2
        interval = "5m"
        delay    = "15s"
        mode     = "fail"
      }
    }
  }
}
