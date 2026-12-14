if docker ps -f name=tdk -q | grep '^';then
  docker exec -it tdk bash
else
  test -f ~/.netrc && NETRC="-v $HOME/.netrc:/root/.netrc:ro"
  test -f /etc/pki/ca-trust/extracted/pem/tls-ca-bundle.pem && CA="-v /etc/pki/ca-trust/extracted/pem/tls-ca-bundle.pem:/etc/ssl/certs/ca-certificates.crt:ro"
  test -f /etc/ssl/certs/ca-certificates.crt && CA="-v /etc/ssl/certs/ca-certificates.crt:/etc/ssl/certs/ca-certificates.crt:ro"

  docker run -it --name tdk --rm \
  -v "$HOME/go":/root/go \
  $NETRC \
  $CA \
  --env CGO_ENABLED=0 druggeri/tdk
fi
