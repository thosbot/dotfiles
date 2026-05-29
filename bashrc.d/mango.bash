export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

source /Users/thomas/.docker/init-bash.sh || true

source $HOME/google-cloud-sdk/path.bash.inc || true
source $HOME/google-cloud-sdk/completion.bash.inc || true

source <(kubectl completion bash) || true
source <(kustomize completion bash) || true
