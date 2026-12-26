FROM nginx:alpine
# 홈페이지 파일만 담는다. 폴더 전체를 COPY하면 작업 문서와 검수 화면까지 공개된다.
COPY index.html /usr/share/nginx/html/index.html
COPY src /usr/share/nginx/html/src
RUN sed -i 's/listen\s*80;/listen 3000;/g' /etc/nginx/conf.d/default.conf
EXPOSE 3000
