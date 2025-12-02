{{/*
Expand the name of the chart.
*/}}
{{- define "microserv-keycloak.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "microserv-keycloak.fullname" -}}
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
{{- define "microserv-keycloak.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "microserv-keycloak.labels" -}}
helm.sh/chart: {{ include "microserv-keycloak.chart" . }}
{{ include "microserv-keycloak.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "microserv-keycloak.selectorLabels" -}}
app.kubernetes.io/name: {{ include "microserv-keycloak.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "microserv-keycloak.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "microserv-keycloak.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}



{{/*
Component-specific labels for MySQL
Usage: {{ include "microserv-keycloak.mysql.labels" . | nindent 4 }}
*/}}
{{- define "microserv-keycloak.mysql.labels" -}}
{{ include "microserv-keycloak.labels" . }}
app.kubernetes.io/component: mysql
{{- end }}

{{/*
Generate the image name with registry prefix if specified
Usage: {{ include "microserv-keycloak.image" (dict "image" .Values.images "global" .Values.global) }}
*/}}
{{- define "microserv-keycloak.image" -}}
{{- if .global.imageRegistry -}}
{{- printf "%s/%s:%s" .global.imageRegistry .image.repository .image.tag -}}
{{- else -}}
{{- printf "%s:%s" .image.repository .image.tag -}}
{{- end -}}
{{- end }}

{{/*
MySQL selector labels
Usage: {{ include "microserv-keycloak.mysql.selectorLabels" . }}
*/}}
{{- define "microserv-keycloak.mysql.selectorLabels" -}}
{{ include "microserv-keycloak.selectorLabels" . }}
app.kubernetes.io/component: mysql
{{- end }}
