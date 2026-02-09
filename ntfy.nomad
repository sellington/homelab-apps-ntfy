job "ntfy" {
  datacenters = ["homelab"]
  type        = "service"

  group "app" {
    count = 1

    network {
      port "http" {
        to = 80
      }
    }

    task "server" {
      driver = "docker"

      config {
        image = "binwiederhier/ntfy:latest"
        ports = ["http"]
        command = "serve"
        volumes = [
          "/mnt/storage/ntfy:/var/cache/ntfy"
        ]
      }

      env {
        TZ = "America/Los_Angeles"
        NTFY_BASE_URL = "https://ntfy.sellingtron.com"
        NTFY_CACHE_FILE = "/var/cache/ntfy/cache.db"
        NTFY_CACHE_DURATION = "12h"
        NTFY_MESSAGE_SIZE_LIMIT = "4096"
        NTFY_ATTACHMENT_CACHE_DIR = "/var/cache/ntfy/attachments"
        NTFY_ATTACHMENT_TOTAL_SIZE_LIMIT = "5G"
        NTFY_ATTACHMENT_FILE_SIZE_LIMIT = "15M"
        NTFY_ATTACHMENT_EXPIRY_DURATION = "3h"
        NTFY_LOG_LEVEL = "info"
      }

      service {
        name = "ntfy"
        port = "http"
        tags = [
          "traefik.enable=true",
          "traefik.http.routers.ntfy.rule=Host(`ntfy.sellingtron.com`)",
          "traefik.http.routers.ntfy.entrypoints=websecure",
          "traefik.http.routers.ntfy.tls.certresolver=letsencrypt"
        ]
      }

      resources {
        cpu    = 200
        memory = 512
      }
    }
  }
}
