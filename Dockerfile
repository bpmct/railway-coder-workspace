FROM codercom/enterprise-base:ubuntu

USER root

COPY entrypoint.sh /coder-entrypoint.sh
RUN chmod +x /coder-entrypoint.sh

# Railway needs a non-exiting process. The entrypoint downloads
# and runs the Coder agent, which is long-lived.
ENTRYPOINT ["/coder-entrypoint.sh"]
