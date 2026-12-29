FROM python:3.12-alpine

LABEL maintainer="Felix Eidler <eidler@spengergasse.at>"       description="OOM-Killer reproduction container (allocates 128 MiB by default)"

ENV ALLOC_MIB=128

CMD ["python3", "-c", "import os; mb = int(os.environ.get('ALLOC_MIB', '128')); print(f'Allocating {mb} MiB...'); x = bytearray(mb * 1024 * 1024); print('Allocated successfully')"]
