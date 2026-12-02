# to build this docker image:
#   docker build .
FROM ghcr.io/hybridgroup/opencv:5.1.0

ENV GOPATH /go

COPY . /go/src/github.com/alexlbc/gocv/v5/

WORKDIR /go/src/github.com/alexlbc/gocv/v5
RUN go build -tags example -o /build/gocv_version ./cmd/version/

CMD ["/build/gocv_version"]
