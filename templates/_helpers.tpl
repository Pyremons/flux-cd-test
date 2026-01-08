{{/*
Create chart name and version as used by the chart label.

si je deploie pas ma db, je pointe sur .Values.db.host
si je deploie ma db, le nom du service est "{{ .Release.Name }}-{{ .Values.db.host }}"
*/}}
{{- define "db.hostname" -}}
{{- printf "%s-%s" .Release.Name .Values.db.host | trunc 63 | trimSuffix "-" }}
{{- end }}