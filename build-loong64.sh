############################### build binary
gox -osarch=linux/loong64 -ldflags "-X gitlab.com/gitlab-org/gitlab-runner/common.NAME=gitlab-runner \
              -X gitlab.com/gitlab-org/gitlab-runner/common.VERSION=17.5.2 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.REVISION=c6eae8d7 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BUILT=2026-07-15T06:12:15+0000 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BRANCH= -w" \
              -output="out/binaries/gitlab-runner-linux-loong64" gitlab.com/gitlab-org/gitlab-runner
gox -osarch=linux/loong64 -ldflags "-X gitlab.com/gitlab-org/gitlab-runner/common.NAME="gitlab-runner-helper" \
              -X gitlab.com/gitlab-org/gitlab-runner/common.VERSION=17.5.2 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.REVISION=c6eae8d7 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BUILT=2026-07-15T06:15:29+0000 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BRANCH= -w" \
              -output=out/binaries/gitlab-runner-helper/gitlab-runner-helper.loong64 gitlab.com/gitlab-org/gitlab-runner/apps/gitlab-runner-helper

# static build binary
CGO_ENABLED=0 gox -osarch=linux/loong64     -tags netgo     -ldflags "-X gitlab.com/gitlab-org/gitlab-runner/common.NAME=gitlab-runner \
              -X gitlab.com/gitlab-org/gitlab-runner/common.VERSION=17.5.2 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.REVISION=c6eae8d7 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BUILT=2026-07-15T06:12:15+0000 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BRANCH= \
              -extldflags '-static' -w"     -output="out/binaries-static/gitlab-runner-linux-loong64"     gitlab.com/gitlab-org/gitlab-runner
CGO_ENABLED=0 gox -osarch=linux/loong64     -tags netgo     -ldflags "-X gitlab.com/gitlab-org/gitlab-runner/common.NAME="gitlab-runner-helper" \
              -X gitlab.com/gitlab-org/gitlab-runner/common.VERSION=17.5.2 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.REVISION=c6eae8d7 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BUILT=2026-07-15T06:15:29+0000 \
              -X gitlab.com/gitlab-org/gitlab-runner/common.BRANCH=  \
              -extldflags '-static' -w"     -output=out/binaries-static/gitlab-runner-helper/gitlab-runner-helper.loong64 gitlab.com/gitlab-org/gitlab-runner/apps/gitlab-runner-helper

############################################# build image
# base alpine
docker build --build-arg http_proxy=  --file dockerfiles/runner-helper/Dockerfile.alpine -t cr.loongnix.cn/gitlab/gitlab-runner-helper:v17.5.2-alpine  dockerfiles/runner-helper

cp dockerfiles/runner/install-deps  dockerfiles/runner/alpine 
docker build --build-arg http_proxy=  --file dockerfiles/runner/alpine/Dockerfile -t cr.loongnix.cn/gitlab/gitlab-runner:v17.5.2-alpine dockerfiles/runner/alpine
rm -rf dockerfiles/runner/alpine/install-deps

# base debian
docker build --build-arg http_proxy=  --file dockerfiles/runner-helper/Dockerfile.ubuntu -t cr.loongnix.cn/gitlab/gitlab-runner-helper:v17.5.2-debian  dockerfiles/runner-helper

cp dockerfiles/runner/install-deps  dockerfiles/runner/ubuntu
docker build --build-arg http_proxy=  --file dockerfiles/runner/ubuntu/Dockerfile -t cr.loongnix.cn/gitlab/gitlab-runner:v17.5.2-debian dockerfiles/runner/ubuntu
rm -rf dockerfiles/runner/ubuntu/install-deps
