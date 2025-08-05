FROM wordpress:latest

# Instalación de dependencias opcionales, por ejemplo msmtp
RUN apt-get update && apt-get install -y msmtp msmtp-mta

COPY msmtp.conf /etc/msmtprc
RUN chmod 600 /etc/msmtprc && chown www-data:www-data /etc/msmtprc