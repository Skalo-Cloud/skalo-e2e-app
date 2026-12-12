# skalo-e2e-app

The app the Skalo fleet end-to-end test deploys: a Dockerfile, built by every builder for every
node, answering `skalo-e2e ok` on port 8080. Changing it changes what the test checks; see
`hosts/panel1/e2e` in the gitops repository.
