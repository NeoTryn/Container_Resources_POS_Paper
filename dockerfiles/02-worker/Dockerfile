FROM alpine:3.20

LABEL maintainer="Felix Eidler <eidler@spengergasse.at>"       description="Minimal non-root worker container for cgroups v2 / QoS demos"

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

USER appuser
WORKDIR /home/appuser

CMD ["sh", "-c", "while true; do sleep 30; done"]
