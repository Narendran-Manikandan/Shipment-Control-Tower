# IT handover note

**Application:** Global Shipment Control Tower (Enphase and EMD)
**Build:** 2026-12-21 11:22 UTC
**Status:** working demo with sample data, not yet a production system.

## 1. How it is built
- One static file, `index.html` (plain HTML, CSS and JavaScript, no server code). Hosted on GitHub Pages.
- Data lives in the browser (`localStorage`, documents in IndexedDB) or, if switched on, in one shared JSON document in Supabase (about 4 MB limit) with documents in Supabase Storage. The SQL for both is in the repository.
- Sign-in uses `users.js`, a public file with salted password hashes. Time zone follows the browser. The app can run on a demo date for training.

## 2. What the demo does not do (decisions for IT)
| Topic | Today | Needed for live |
|---|---|---|
| **Sign-in** | Gate only. `users.js` is public. | Company single sign-on (for example Microsoft Entra ID) or Supabase Auth. |
| **Access control** | Roles are enforced in the page. Anyone with the Supabase key can read or change the data. | Row-level security in the database, one policy per role, Entity, shipper, consignee, warehouse and carrier. |
| **Email** | Emails are recorded on the Email Outbox screen, not sent. | Connect the company mail service (for example Power Automate or SMTP) and sign off the templates. |
| **Data size** | One JSON document, about 4 MB. | A real database with one table per record type. The data is already grouped into named sets (shipments, milestones, delivery slots and so on), which eases that move. |
| **Documents** | Stored per browser, or in a Supabase bucket. | Company document store with virus scanning and retention. |
| **Audit log** | Kept in the same data, editable by an admin. | Append-only audit table. |
| **Browsers tested** | Chromium. Safari, Firefox and phones are not tested. | Full browser and device test. |

## 3. Entities (Enphase and EMD)
- Every shipment line carries `Entity`. IDs are `<ENP|EMD>-<yymm>-<number>`. The number is one running count per Entity for the calendar year (restarts at 1 each January), demo shipments are not counted, and a number is never reused.
- Changing an Entity changes the ID (next number of the new Entity, current year and month). The old ID is kept in `prevIds` and stays searchable. Stored document files keep their original storage path, so links do not break.
- The first time this build opens existing data, old IDs (`YC-...`) are converted to `ENP-...` with Entity = Enphase. This is a one-time, in-place change. **Export a backup first** (Administration, Settings, Data and demo, Data backup).
- Access is not limited by Entity. It follows shipper, consignee, warehouse and carrier, as agreed.

## 3b. Movement Type, invoice types, live look

- Every shipment has a required Movement Type (Inbound / Outbound / Transfers). Bulk files need a `MovementType` column; the old Freight/Courier column is now `Service`.
- Invoice types are managed in Administration, Finance and payment.
- With shared storage configured the app hides the demo bar and master-file dock automatically (no code change needed for go-live).

## 3c. Recent features IT should know about

- **Shipment window tabs and access (26 Dec):** access items `tab_items`, `tab_docs`, `tab_msgs`, `tab_freight` (module "Shipment window tabs" on the Role access page). Migration flag `settings.permV7` grants the defaults once; the partner roles get them from `defaultPartnerAccess` and `defaultPexecAccess`. Track and Trace range is `S.ui.ttr` (90, 180, 365 or 0 for all).

- **Carrier-added shipments** (Carrier Updates): carriers can add a shipment that is not listed; it carries a temporary `NEW-` ID and "Pending verification" until logistics completes Entity, Movement Type, Shipment Type and item details. Switch and To/CC list: Administration, Finance and payment, Carrier-added Shipments.
- **Container types, TEU and pallets** on the Control Tower; **overdue tiles** on Carrier Updates and Milestones; the **slot booking pop-up** replaces the Book a Slot tab.
- **Redirects:** the "Redirects: request a redirect" access item decides who sees the request buttons (default on for External Logistics Partner, Partner Executive and Warehouse Team).
- **SCM Search** column choices and saved searches are stored per user in the app settings (so they follow the user in shared storage).
- **Slot capacity** is optional per warehouse (fields `slotCap`, `slotMax`, `slotP20`, `slotP40`, `slotAuto` on the warehouse record). Each slot request carries `pallets`. A warehouse with no capacity set keeps one delivery per slot.
- **Short chips** ENP, EMD, IB, OB, TO are display only; stored values and exports use the full words.

## 3a. Guidance and personal settings
- Tips, field hints, remembered carrier/warehouse/shipper and spacing choice are stored in each user's own browser (`localStorage`). They are not shared between devices and hold no shipment data.

## 4. Go-live checklist
1. Take a backup of the current data.
2. Replace `index.html` and `README.md`, keep `users.js`.
3. Hard-refresh every browser once.
4. Confirm shipments show ENP or EMD IDs and that old IDs still search.
5. Remove the sample history (Administration, Settings, Data and demo).
6. Replace the demo sign-in and the Supabase key (see section 2).
7. Run the Administration, Go live checklist, which lists what is still open.

## 5. Support
- Report a problem: the link under the user's name in the left menu records the page, role and browser.
- Version: shown at the bottom of the left menu.
