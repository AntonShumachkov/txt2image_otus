FROM nvidia/cuda:12.2.0-runtime-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive LANG=C TZ=UTC
ENV TERM=linux

# install some basic utilities
RUN set -xue ;\
    apt-get update ;\
    apt-get install -y --no-install-recommends \
        build-essential \
        libsm6 \
        libxext6 \
        libxrender-dev \
        libglib2.0-0 \
        wget \
        python3-dev \
        python3-pip \
    ;\
    rm -rf /var/lib/apt/lists/*

# install libs and frameworks
RUN pip3 install --upgrade pip ;\
    pip3 install setuptools ;\
    pip3 install numpy ;\
    pip3 install matplotlib ;\
    pip3 install opencv-python ;\
    pip3 install torch torchvision ;\
    pip3 install tensorflow ;\
    pip3 install jupyterlab ;\
    pip3 install tqdm

RUN pip3 install prettytable
RUN pip install -U sentence-transformers
RUN pip install tf-keras

WORKDIR /home

RUN apt-get -y update
RUN apt-get -y install git

RUN pip install opencv-python
RUN apt-get update && apt-get install ffmpeg libsm6 libxext6  -y
RUN pip install ultralytics
RUN pip install pycocotools
RUN pip install torchreid

RUN pip install --upgrade diffusers accelerate transformers

RUN git clone https://github.com/huggingface/diffusers.git \
    && cd diffusers \
    && pip install -e .


RUN pip install --no-cache-dir \
    accelerate>=0.16.0 \
    torchvision \
    transformers>=4.25.1 \
    ftfy \
    tensorboard \
    Jinja2 \
    peft>=0.17.0

WORKDIR /home/home

RUN pip install bitsandbytes
RUN pip install huggingface-hub

# run the command
#CMD ["/bin/bash"]
CMD ["jupyter", "lab", "--port=8789", "--no-browser", "--ip=0.0.0.0", "--allow-root"]
