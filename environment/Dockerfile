FROM python@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b
WORKDIR /app
RUN pip install --no-cache-dir pytest==8.4.1 pytest-json-ctrf==0.3.5
COPY access.log /app/access.log
