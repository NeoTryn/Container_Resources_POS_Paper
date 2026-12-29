FROM alpine:3.20

LABEL maintainer="Felix Eidler <eidler@spengergasse.at>"       description="CPU throttling stress test reading cgroups v2 cpu.stat"

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
