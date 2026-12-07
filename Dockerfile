FROM mambaorg/micromamba:2.4.0
COPY --chown=$MAMBA_USER:$MAMBA_USER environment.yml /tmp/environment.yml
RUN micromamba install -y -n base -f /tmp/environment.yml && \
    micromamba clean -a -y
ENV PATH=/opt/conda/bin:$PATH
