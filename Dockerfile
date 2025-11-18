FROM ubuntu:22.04

# Instalar SSH y sudo
RUN apt-get update && apt-get install -y openssh-server sudo

# Crear usuario ansible
RUN useradd -m -s /bin/bash ansible \
    && echo 'ansible:ansible' | chpasswd \
    && usermod -aG sudo ansible

# Permitir sudo sin password
RUN echo 'ansible ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Configurar SSH
RUN mkdir /var/run/sshd

# Exponer puerto SSH
EXPOSE 22

# Mantener SSH corriendo
CMD ["/usr/sbin/sshd", "-D"]
