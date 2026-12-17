pipeline {
    agent none
    parameters {
        booleanParam(name: 'NO_CACHE', defaultValue: false,
            description: 'Force podman build --no-cache. Off = fast incremental.')
    }
    environment {
        IMAGE_NAME = 'comm-594ct'
        CONTAINER_REGISTRY = 'registry.cloud.college.ucsb.edu'
    }
    stages {
        stage('Build Test') {
            stages {
                stage('Build') {
                    steps {
                        echo "NO_CACHE = ${params.NO_CACHE}"
                        sh 'podman build -t $IMAGE_NAME --pull --force-rm ' + (params.NO_CACHE ? '--no-cache' : '') + ' .'
                    }
                }
                stage('Test') {
                    steps {
                        sh 'podman run -it --rm --pull=never localhost/$IMAGE_NAME python -c "from bertopic import BERTopic"'
                        sh 'podman run -it --rm --pull=never -e"TF_ENABLE_ONEDNN_OPTS=0" localhost/$IMAGE_NAME python -c "import afinn; import datasets; import gensim; import jax; import keras; import matplotlib; import nltk; import numpy; import pandas; import praw; import jq; import pyLDAvis; from pytensor import tensor as pt; import scipy; import scrapy; import seaborn; import selenium; import sklearn; import statsmodels; import sympy; import tensorflow; import tokenizers; import top2vec; import torch; import transformers; import wordcloud; import yellowbrick; import zstandard"'
                        sh 'podman run -it --rm --pull=never localhost/$IMAGE_NAME python -c "import jupyterlab; import ipykernel; import ipywidgets; import tqdm; import dotenv; import numpy; import pandas; import matplotlib; import sklearn; import statsmodels; import openpyxl; import requests; import httpx; import bs4; import lxml; import lxml_html_clean; import newspaper; import feedparser; import praw; import googleapiclient; import atproto; import vaderSentiment; import wordcloud; import gensim; import pyLDAvis; import tiktoken; import torch; import sentence_transformers; import bertopic; import umap; import hdbscan; import plotly; import openai; import pydantic; import krippendorff; import PIL; import cv2; import torchvision; import open_clip; import cairosvg"'
                        sh 'podman run -it --rm --pull=never localhost/$IMAGE_NAME jupyter labextension list | grep "@jupyter-ai" | grep "@jupyter-ai.*enabled.*OK"'
                        sh 'podman run -d --name=$IMAGE_NAME --rm --pull=never -p 8888:8888 localhost/$IMAGE_NAME start-notebook.sh --NotebookApp.token="jenkinstest"'
                        sh 'sleep 10 && curl -v http://localhost:8888/lab?token=jenkinstest 2>&1 | grep -P "HTTP\\S+\\s200\\s+[\\w\\s]+\\s*$"'
                        sh 'curl -v http://localhost:8888/tree?token=jenkinstest 2>&1 | grep -P "HTTP\\S+\\s200\\s+[\\w\\s]+\\s*$"'
                    }
                    post {
                        always {
                            sh 'podman rm -ifv $IMAGE_NAME'
                        }
                        unsuccessful {
                            sh 'podman rmi -i localhost/$IMAGE_NAME || true'
                    }
                }
            }
            post { success { sh 'podman rmi -i localhost/$IMAGE_NAME || true' } }
        }
    }
    post {
        success { echo "Build ${env.JOB_NAME} ${env.BUILD_NUMBER} OK (${env.BUILD_URL})" }
        failure { echo "Build ${env.JOB_NAME} ${env.BUILD_NUMBER} FAILED (${env.BUILD_URL})" }
    }
}
