FROM alpine/git:latest
WORKDIR /clone-workspace
RUN git clone https://github.com/jimmyGALLAND/LodeRunner_TotalRecall.git
FROM node:latest
COPY --from=0 /clone-workspace/LodeRunner_TotalRecall  /opt
RUN npm install -g minimize-js typescript && minimize-js /opt
FROM httpd:2.4
COPY --from=1 /opt /usr/local/apache2/htdocs
COPY ./conf/httpd.conf /usr/local/apache2/conf/httpd.conf
