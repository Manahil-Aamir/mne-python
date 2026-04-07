FROM python:3.11-slim

WORKDIR /app

# Install Git and build tools
RUN apt-get update && apt-get install -y git build-essential && rm -rf /var/lib/apt/lists/*

COPY requirements_base.txt requirements_testing.txt requirements_testing_extra.txt requirements_hdf5.txt ./
RUN python -m pip install -r requirements_base.txt \
    && python -m pip install -r requirements_hdf5.txt \
    && python -m pip install -r requirements_testing.txt \
    && python -m pip install -r requirements_testing_extra.txt

COPY . .
RUN python -m pip install -e .

CMD ["pytest", "-q", "mne/tests/test_import_nesting.py"]