{{/*
Expand the name of the chart.
*/}}
{{- define "sabnzbd.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "sabnzbd.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "sabnzbd.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "sabnzbd.labels" -}}
helm.sh/chart: {{ include "sabnzbd.chart" . }}
{{ include "sabnzbd.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "sabnzbd.selectorLabels" -}}
app.kubernetes.io/name: {{ include "sabnzbd.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}



{{/*
Resolve the webui ingress TLS secret name (value, else <fullname>-webui-tls).
*/}}
{{- define "sabnzbd.webuiSecretName" -}}
{{- if .Values.ingress.webui.secretName -}}
{{ .Values.ingress.webui.secretName }}
{{- else -}}
{{ include "sabnzbd.fullname" . }}-webui-tls
{{- end -}}
{{- end }}

{{/*
Resolve the api ingress TLS secret name (value, else <fullname>-api-tls).
*/}}
{{- define "sabnzbd.apiSecretName" -}}
{{- if .Values.ingress.api.secretName -}}
{{ .Values.ingress.api.secretName }}
{{- else -}}
{{ include "sabnzbd.fullname" . }}-api-tls
{{- end -}}
{{- end }}
