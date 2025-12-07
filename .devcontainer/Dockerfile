FROM mcr.microsoft.com/devcontainers/java:0-11

# Avoid warnings by switching to noninteractive
ENV DEBIAN_FRONTEND=noninteractive

# The vscode server hangs if it can't find the user, so we add it
ARG USERNAME=vscode
ARG USER_UID=1000
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME || true && \
    useradd --uid $USER_UID --gid $USER_GID -m $USERNAME || true

# [Optional] Add sudo support. Omit if you don't need to install software after connecting.
# ARG INSTALL_SUDO="true"

# RUN if [ "$INSTALL_SUDO" = "true" ]; then \
#         apt-get update && \
#         apt-get -y install sudo && \
#         echo "$USERNAME ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME && \
#         chmod 0440 /etc/sudoers.d/$USERNAME; \
#     fi

# Clean up
RUN apt-get autoremove -y && \
    apt-get clean -y && \
    rm -rf /var/lib/apt/lists/*

# Switch back to dialog for any ad-hoc use of apt-get
ENV DEBIAN_FRONTEND=dialog
