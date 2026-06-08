FROM rabbitmq:3-management
LABEL maintainer="student"
LABEL description="RabbitMQ with Management Plugin"
COPY rabbitmq.conf /etc/rabbitmq/rabbitmq.conf
EXPOSE 5672 15672 25672
HEALTHCHECK --interval=30s --timeout=10s --retries=5 \
  CMD rabbitmq-diagnostics ping || exit 1
