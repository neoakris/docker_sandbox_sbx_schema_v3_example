FROM scratch
COPY --chown=1000:1000 settings.json /home/agent/.pi/agent/settings.json
COPY --chown=1000:1000 models.json /home/agent/.pi/agent/models.json
# Note: custom-pi-image is configured with username of agent, user & group id of 1000:1000