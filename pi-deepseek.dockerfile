# syntax=docker/dockerfile:1

FROM docker.io/sbx/pi:latest

USER root

# Drop the official image's embedded kit descriptor (Anthropic network access
# + Anthropic credential) so this workload only carries DeepSeek.
RUN rm -rf /usr/share/sandbox/kit/pi

# Relabel: nothing should resolve the descriptor we removed.
LABEL com.docker.dash.kit="pi-deepseek"

USER agent
