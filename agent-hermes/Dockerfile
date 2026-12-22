FROM nousresearch/hermes-agent:stable

USER root

# Create non-root 'app' user (1500:1500) and writable /sandbox directory
RUN groupadd --gid 1500 app \
    && useradd --uid 1500 --gid app --create-home app \
    && install -d -o app -g app /sandbox /sandbox/.hermes \
    && chmod -R a+rX /opt/hermes

WORKDIR /sandbox

# Bake config.yaml and custom skills into /sandbox/.hermes
COPY --chown=app:app hermes-config/ /sandbox/.hermes/
# COPY --chown=app:app skills/ /sandbox/.hermes/

EXPOSE 8080

USER app

CMD ["/opt/hermes/.venv/bin/hermes", "gateway", "run"]
