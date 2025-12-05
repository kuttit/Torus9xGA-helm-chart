{{- define "torus9x.host" -}}
{{- $domain := .Values.global.baseDomain -}}
{{- $prefix := (printf "%s" .Values.global.subdomainPrefix) -}}
{{- if .Values.global.subdomainPrefix }}
{{- printf "%s.%s" .Values.global.subdomainPrefix $domain -}}
{{- else }}
{{- printf "%s.%s" "tgadr" $domain -}}
{{- end }}
{{- end }}


{{- define "torus9x.apiBase" -}}
{{- $tenant := .Values.tenant.id | lower -}}
{{- $ver := .Values.tenant.version | lower -}}
{{- $sub := .Values.tenant.subversion | lower -}}
{{- $apiVer := .Values.tenant.apiVersion | lower -}}
{{- printf "%s/%s/%s/%s" $tenant $ver $sub $apiVer -}}
{{- end }}