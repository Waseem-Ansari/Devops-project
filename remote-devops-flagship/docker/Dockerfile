# ---------- Stage 1: Build dependencies ----------
FROM python:3.12-slim AS builder

# Set environment variables
#sets a variable pointing to /opt/venv

ENV VIRTUAL_ENV=/opt/venv

#adds the virtual environment's bin directory to the PATH, so that the Python interpreter and installed packages can be found
#puts /opt/venv/bin at the very front of Linux's search list for executable programs.

ENV PATH="${VIRTUAL_ENV}/bin:$PATH"

#Creates an isolated Python environment inside /opt/venv.

RUN python -m venv $VIRTUAL_ENV

WORKDIR /build

COPY app/requirements.txt .

#--no-cache-dir: Tells pip to delete the downloaded .whl / .tar.gz installer files immediately after installing.
#Updates pip first so it doesn't fail on modern package formats.
RUN pip install --no-cache-dir --upgrade pip "setuptools>=78.1.1" \
    && pip install --no-cache-dir -r requirements.txt


# ---------- Stage 2: Runtime ----------
FROM python:3.12-slim AS runtime

# Set environment variables
ENV VIRTUAL_ENV=/opt/venv
ENV PATH="${VIRTUAL_ENV}/bin:$PATH"
#Stops Python from creating __pycache__ folders and .pyc compiled files.
#Those files speed up repeated local runs, which is useless in a container that starts once and gets thrown away later. They just waste disk space.
ENV PYTHONDONTWRITEBYTECODE=1
#Forces Python to send print() and error logs straight to the terminal immediately instead of holding them in memory.
#Without this, if your app crashes, Python might die before flushing its memory buffer—leaving you with zero error logs to debug what happened.
ENV PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/* 

WORKDIR /app

# Copy the virtual environment from the builder stage
COPY --from=builder $VIRTUAL_ENV $VIRTUAL_ENV

# Copy the application code
COPY app/app.py .

# Remove setuptools and the base image's stale buildinfo SBOM metadata
RUN find / -iname "*setuptools*" -exec rm -rf {} + 2>/dev/null || true \
    && find / -iname "*.spdx*" -exec rm -rf {} + 2>/dev/null || true \
    && rm -rf /root/buildinfo

# Create an unprivileged user and switch to it
#Gives appuser a /home/appuser directory (some Python libraries crash if there is no home folder to write config/cache files to).
#uid Real human users on your host server normally get UIDs 1000, 1001, 1002, etc. If you don't specify a UID, Docker gives appuser UID 1000. If a hacker escapes your container, the host computer thinks they are the real admin (1000). Setting --uid 10001 gives the container a high "visitor badge" that belongs to nobody on the real server.
RUN useradd --create-home --uid 10001 appuser \
#Gives appuser recursive (-R) ownership of the /app folder so the app can read/write its own files.
    && chown -R appuser:appuser /app
USER appuser


EXPOSE 8000

# Container health check
HEALTHCHECK --interval=30s --timeout=5s \
    --start-period=10s --retries=3 \
#Uses built-in Python urllib because 'curl' is not installed in slim images; '|| exit 1' tells Docker it failed
   CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=3)" || exit 1
# Start production server (Gunicorn handles multiple requests; Flask/Python dev server cannot)
# --bind 0.0.0.0:8000 opens port 8000 to outside traffic (127.0.0.1 would block external requests)
# file 'app.py' -> variable 'app'
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "app:app"]