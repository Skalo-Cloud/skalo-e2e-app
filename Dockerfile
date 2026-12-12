# The app the fleet end-to-end test deploys (Skalo-Cloud/gitops, hosts/panel1/e2e): built by
# every builder for every node, then fetched through the edge. Keep it tiny and dependency-free.
FROM busybox:1.37
RUN mkdir -p /www && echo "skalo-e2e ok" > /www/index.html
EXPOSE 8080
CMD ["httpd", "-f", "-p", "8080", "-h", "/www"]
