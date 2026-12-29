FROM nginxinc/nginx-unprivileged:1.27-alpine

LABEL maintainer="Felix Eidler <eidler@spengergasse.at>"       description="Hardened unprivileged Nginx image for cgroups v2 & sysctl demos"

# Sicherheitsbewusstes Standard-Config-Snippet kopieren
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

HEALTHCHECK --interval=10s --timeout=3s --retries=3   CMD wget -qO- http://127.0.0.1:8080/health || exit 1

USER 101
CMD ["nginx", "-g", "daemon off;"]
