FROM registry.cloud.college.ucsb.edu/ucsb/scipy-base:latest

LABEL maintainer="LSIT Systems <lsitops@lsit.ucsb.edu>"
LABEL python.version="$(python --version 2>&1 | awk '{print $2}')"

USER root

RUN apt-get update &&\
    apt-get install -y --no-install-recommends python3-full libcairo2 &&\
    apt-get clean &&\
    rm -rf /var/lib/apt/lists/*

RUN mamba install -y -c conda-forge \
    datasets \
    jax \
    keras \
    nltk \
    praw \
    pyLDAvis \
    pytorch \
    scrapy \
    selenium \
    tokenizers \
    transformers \
    webdriver-manager \
    wordcloud \
    yellowbrick \
    zstandard

RUN pip install --no-cache-dir \
    torchvision --index-url https://download.pytorch.org/whl/cpu

RUN pip install --no-cache-dir \ 
    afinn \
    atproto \
    beautifulsoup4 \
    bertopic \
    cairosvg \
    feedparser \
    gensim \
    google-api-python-client \
    hdbscan \
    httpx \
    ipykernel \
    ipywidgets \
    jq \
    jupyterlab \
    krippendorff \
    lxml \
    lxml_html_clean \
    matplotlib \
    newspaper4k \
    numpy \
    openai \
    open_clip_torch \
    "opencv-python-headless<5" \
    openpyxl \
    pandas \
    pillow \
    plotly \
    praw \
    pydantic \
    pyLDAvis \
    pytensor \
    python-dotenv \
    requests \
    scikit-learn \
    sentence-transformers \
    statsmodels \
    tensorflow-cpu \
    tf-keras \
    tiktoken \
    top2vec \
    tqdm \
    umap-learn \
    vaderSentiment \
    wordcloud \
    && /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

USER $NB_USER
