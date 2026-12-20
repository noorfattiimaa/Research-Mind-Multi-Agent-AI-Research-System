FROM python:3.13-slim
ENV SAVE_HISTORY=0 PORT=8501
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && pip check && useradd -m research
COPY app.py .
USER research
EXPOSE 8501
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s CMD python -c "import os,urllib.request as u; u.urlopen('http://127.0.0.1:' + os.environ['PORT'] + '/_stcore/health', timeout=3)"
CMD ["sh","-c","exec streamlit run app.py --server.headless=true --theme.base=light --browser.gatherUsageStats=false --server.address=0.0.0.0 --server.port=$PORT"]
