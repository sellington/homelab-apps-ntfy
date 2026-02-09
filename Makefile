.PHONY: deploy stop status

deploy:
	nomad job run ntfy.nomad

stop:
	nomad job stop -purge $(basename ntfy.nomad .nomad)

status:
	nomad job status $(basename ntfy.nomad .nomad)
