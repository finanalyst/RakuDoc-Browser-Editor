FROM docker.io/finanalyst/raku-cro-rrr-base

RUN mkdir browser browser/assets browser/samples
RUN adduser -D rakudocer
RUN chown rakudocer:rakudocer browser browser/samples browser/assets
WORKDIR browser
ARG CACHEBUST=abcd
COPY samples/ ./samples
COPY assets/ ./assets
COPY MakeDynamics.raku .
RUN raku MakeDynamics.raku
RUN sass assets/browser.scss:assets/browser.css
COPY dev-WebServeBrowser.raku .
RUN raku -c dev-WebServeBrowser.raku
#USER rakudocer
CMD raku dev-WebServeBrowser.raku
