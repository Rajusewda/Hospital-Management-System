# Hospital Management System

A Salesforce app (Lightning Web Components + Apex) for managing patients, doctors,
appointments, admissions, wards, beds, treatments, and billing.


## Screenshots

| Dashboard | Patient Admission |
|---|---|
| ![Dashboard](docs/screenshots/dashboard.png) | ![Admission](docs/screenshots/admission.png) |

| Book Appointment | Billing |
|---|---|
| ![Appointment](docs/screenshots/appointment.png) | ![Billing](docs/screenshots/billing.png) |

## What's in this repo

```
force-app/main/default/
├── classes/           Apex classes (Selector / Service / Controller / TriggerHandler layers)
├── triggers/           Apex triggers (one per object, delegating to a handler class)
├── lwc/                Lightning Web Components (management forms, dashboards, lookups)
├── objects/             Custom object + field metadata  ⚠ see note below
├── flows/                Flow metadata (e.g. Bed Status flow)  ⚠ see note below
├── permissionsets/
├── layouts/
├── flexipages/
├── applications/
├── tabs/
└── contentassets/ , staticresources/
```

## ⚠️ Before your first commit

The `objects/` folder here only contains what was already present in the original
project export — it does **not** yet include the full set of custom object/field/
validation-rule metadata, and there is no `flows/` content at all yet, even though
flows exist in the org (e.g. "Bed Status flow"). Salesforce stores validation rules as
child metadata of the object they belong to, so retrieving `CustomObject` retrieves
both fields *and* validation rules together.

Before pushing to GitHub, retrieve the full metadata from your org so the repo actually
reflects what's live:

```bash
# from the project root, authenticated against your org
sf project retrieve start --target-org <your-org-alias-or-username> --metadata CustomObject Flow
```

This pulls down, per object: fields, validation rules, record types, list views, etc.,
plus every Flow. If you use other metadata types not listed above (e.g. Permission
Sets, Reports, Dashboards, Email Templates), retrieve those explicitly too — `sf
project retrieve start --metadata <MetadataType>` for whichever types you use, or
generate a full org manifest first:

```bash
sf project generate manifest --from-org <your-org-alias-or-username> --output-dir manifest
sf project retrieve start --manifest manifest/package.xml
```

Review `git status` / `git diff` afterwards so you know exactly what got pulled in
before committing it.

## Pushing to GitHub

```bash
cd "Hospital Management System"
git init
git add .
git commit -m "Initial commit: Hospital Management System"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

If the repo already exists on GitHub with content (e.g. you created it with a README),
either clone it first and copy this project into it, or run `git pull --rebase origin
main` before pushing to avoid a conflicting history.

## Local development

```bash
npm install
npm run test:unit        # Jest tests for all LWC
npm run lint              # ESLint
```

## Architecture notes

- Each custom object follows a **Selector → Service → Controller → TriggerHandler**
  layering: Selectors own SOQL, Services own business logic/DML, Controllers expose
  `@AuraEnabled` methods to LWC, and TriggerHandlers contain bulkified trigger logic.
- Reusable lookup components (`patientLookup`, `doctorLookup`, `wardLookup`,
  `bedLookup`, `admissionLookup`) provide type-ahead search instead of raw Id fields,
  with cascading filters where relevant (e.g. Bed is filtered by selected Ward).
- `ldsUtils` is a shared (non-visual) LWC module for parsing Apex/LDS error
  messages — it has no HTML and is imported directly by other components.
- No Apex test classes exist yet — required before this can be deployed to
  production (Salesforce enforces ≥75% code coverage).
