# Utilise Ubuntu comme image de base
FROM nvidia/cuda:12.5.1-cudnn-devel-ubuntu20.04

WORKDIR /home/workdir

# Définir les variables d'environnement
ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/home/workdir/venv/bin:${PATH}"

# Installer les paquets nécessaires
RUN apt-get update && \
    apt-get install -y python3 python3-pip python3-venv sudo nano tree nvidia-container-toolkit wget && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Créer un environnement virtuel
RUN python3 -m venv /home/workdir/venv

# Installer Jupyter Lab et les paquets Python à l'intérieur de l'environnement virtuel
RUN pip install --upgrade pip && \
    pip install jupyterlab

# Installer Miniconda pour pouvoir installer xeus-cling
RUN wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O /tmp/miniconda.sh && \
    bash /tmp/miniconda.sh -b -p /opt/conda && \
    rm /tmp/miniconda.sh

ENV PATH="/opt/conda/bin:${PATH}"

# Installer xeus-cling avec conda
RUN conda install -y -c conda-forge xeus-cling

# Installer bash_kernel avec conda
RUN conda install -y -c conda-forge bash_kernel

# Installer bash_kernel dans Jupyter
RUN python -m bash_kernel.install

# Créer les répertoires nécessaires avec les permissions correctes
RUN mkdir -p /home/workdir/host

COPY requirements.txt .

RUN pip install --no-cache-dir -r ./requirements.txt

# Exposer le port que Jupyter Lab utilise
EXPOSE 8000

# Lancer Jupyter Lab en utilisant le serveur IP 0.0.0.0 pour permettre l'accès externe
ENTRYPOINT ["jupyter", "lab", "--config=/root/.jupyter/jupyter_lab_conf.py"]
