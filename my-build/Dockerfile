FROM ubuntu:22.04
WORKDIR /workspace 
COPY . .
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip git  gnupg wget bash ca-certificates && rm -rf /var/lib/apt/lists/*
RUN wget -O - https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
RUN echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com jammy main" | tee /etc/apt/sources.list.d/hashicorp.list
RUN apt-get update && apt-get install -y terraform


RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
RUN unzip awscliv2.zip && ./aws/install && rm -rf aws awscliv2.zip
CMD ["/bin/bash"]