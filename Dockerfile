# The load-test variant: identical to main, but every build holds its build slot for 60 s without
# using CPU, so a burst of deploys shows how the builders queue. Not used by the nightly e2e.
FROM busybox:1.37
RUN sleep 60 && mkdir -p /www && echo "skalo-e2e ok" > /www/index.html
EXPOSE 8080
CMD ["httpd", "-f", "-p", "8080", "-h", "/www"]
