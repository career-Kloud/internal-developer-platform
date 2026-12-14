# 2. Backstage: developer portal replacing Port

Backstage is the developer portal in this design. Its core capabilities include Software Catalog, Software Templates/Scaffolder, TechDocs, search and plugins.

## Generate the application

Use the official generator so compatible package versions are selected at creation time:
```bash
npx @backstage/create-app@latest
cd backstage
yarn install
yarn dev
```

## Add GitHub integration

Configure GitHub App or approved token-based integration. Prefer a GitHub App with least-privilege repository permissions. Do not commit credentials.

## Configure Okta OIDC

The `platform/backstage/app-config.example.yaml` file shows the configuration contract. Populate Okta metadata URL, client ID and secret through runtime environment variables. Configure exact callback URLs in Okta. Enable group claims and map groups to Backstage permissions.

## Register catalogue data

The `platform/backstage/catalog` folder includes a Location, Groups, System and Component. Backstage catalog entities are metadata-as-code stored in source control.

## Golden path

The template `platform/backstage/templates/python-service/template.yaml`:
1. Requests service name, description, owner and GitHub destination.
2. Fetches a service skeleton.
3. Publishes a GitHub repository.
4. Registers the new component in the catalogue.

The template relies on the Backstage Scaffolder backend and GitHub publishing action. Configure the GitHub integration and action package in the generated app before use.

## Kubernetes plugin

Install the frontend and backend Kubernetes plugins and configure cluster access with read-only permissions. Add `backstage.io/kubernetes-id` and namespace annotations to catalogue entities.

## Reading

- https://backstage.io/docs/
- https://backstage.io/docs/features/software-catalog/
- https://backstage.io/docs/features/software-templates/
- https://backstage.io/docs/features/kubernetes/
