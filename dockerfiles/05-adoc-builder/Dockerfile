FROM ruby:3.3-bookworm

LABEL maintainer="Felix Eidler <eidler@spengergasse.at>"       description="Reproducible AsciiDoc -> PDF builder with PlantUML, Graphviz/DOT and ditaa"

RUN apt-get update && apt-get install -y --no-install-recommends       default-jre-headless       graphviz       ditaa       plantuml       fonts-liberation     && rm -rf /var/lib/apt/lists/*

RUN gem install --no-document       asciidoctor       asciidoctor-pdf       asciidoctor-diagram

WORKDIR /work

ENTRYPOINT ["asciidoctor-pdf"]
