{{- /* The certificate names SLM_HOSTNAME and, if set, SLM_IP as IP SAN: clients that reach the SLM by its IP
       address (or whose SLM_HOSTNAME is an IP address) check the IP against the IP SANs only. */ -}}
{{- if env "SLM_IP" }}
{{ with secret "pki_int_slm/issue/traefik" (printf "common_name=%s" (env "SLM_HOSTNAME")) (printf "ip_sans=%s" (env "SLM_IP")) }}
{{ .Data.private_key }}
{{ .Data.certificate }}
{{- range .Data.ca_chain }}
{{ . }}
{{- end }}
{{ end }}
{{- else }}
{{ with secret "pki_int_slm/issue/traefik" (printf "common_name=%s" (env "SLM_HOSTNAME")) }}
{{ .Data.private_key }}
{{ .Data.certificate }}
{{- range .Data.ca_chain }}
{{ . }}
{{- end }}
{{ end }}
{{- end }}
