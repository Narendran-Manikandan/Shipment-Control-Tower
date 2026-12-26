# Change log

## 26 Dec 2026 (Track and Trace time range, compact results, shipment window tabs)

- **Track and Trace shows the last 90 days by default.** A "Show shipments from" selector offers Last 90 days, Last 180 days, Last 1 year and All. The date used is the delivered date for delivered shipments, otherwise the due date. A line under the search shows the count and, when older matches exist, an "N older matches, show all" link. The choice is kept for the next search.
- **Compact result cards (about 100 px instead of about 190 px):** ID, chips, route and "Matched" tag on the first row; timeline, PO numbers, tracking, container and delivery slot on the second, with the three buttons at the right (below on narrower screens). Several POs show the first one with a "+N" suffix (hover for the full list).
- **Fixed:** a second, duplicate movement chip (IB, OB, TO) that appeared after the shipment ID on result cards.
- **Shipment window now has tabs, so the first page is short:** Summary (milestone graph, milestones, customs and free time, History, shipment facts and details, Complete history, Add remark), Items in this shipment, Shipment documents, Messages and Freight documents (confidential, shown with a lock). The freight invoice block, the freight documents and quote approvals moved to the Freight documents tab; the items table moved to its own tab; the shipment documents list and checklist moved to Shipment documents.
- **Administration, Role access:** a new "Shipment window tabs" group with four access items (Items, Shipment documents, Messages, Freight documents). Summary is always shown. Defaults: Items, Shipment documents and Messages for every role; Freight documents for roles that already have freight cost, invoice, freight audit or settings access, and for Carrier Partner (own invoices only). External Logistics Partner, Partner Executive, Logistics Executive, Associate, Warehouse Lead and Warehouse Team do not get the Freight documents tab until it is switched on. A tab a role cannot see also cannot be opened by link.

## 25 Dec 2026 (slot capacity and tidy-ups)

- **Delivery slots can be filled by pallets, so one pallet no longer blocks a whole slot.** Set per warehouse in Delivery Management, Slot Settings: **pallets per slot**, **maximum loads per slot**, what a **20ft and a 40ft container count as** (10 and 20 pallets by default) and an optional **automatic approval when the load fits**. Leave pallets per slot empty to keep one delivery per slot, exactly as before.
- **Carrier booking pop-up:** a "Pallets in this load" box (filled from the shipment's Pallets field or its container type, editable) and slots that show the room left ("Room for 13") with a bar. Loads bigger than the room left cannot take that slot. A load bigger than a whole slot needs an empty slot.
- **Warehouse team:** the Schedule shows pallets used against capacity for each slot and every load in it. The request window lists other slots that day that already have loads and enough room, with "Move into 11:00", which sends the carrier a proposal. Approve, propose and reject work as before.
- The request, its email and the export carry the pallet count. Requests booked before capacity was set count as a full slot.
- **SCM Search** has no outer boxes now and the column headings are plain bold text, in a flat layout like the reference. Long names wrap so the 11 default columns fit.
- **Submitted invoices panel** (Freight Invoice form) is softly highlighted: grey panel, thin accent bar, green tick, count badge, a darker Total submitted row, and a divider "New invoice to submit" before the fields.
- **Request a Redirect picker** has an Invoice number column and finds shipments by invoice number.

## 25 Dec 2026 (layout, chips and redirects)

- **Freight Invoice form:** an "Already submitted for this shipment (N)" table at the top, for first and additional invoices (Reference, Invoice number, Date, Type, Value, Status, Submitted, and a Total submitted line). It shows only the same carrier's invoices, never other carriers'. A red warning appears while typing an invoice number that was already submitted. The check on Submit stays. The list is hidden when nothing has been submitted yet and becomes cards on phones.
- **Track and Trace cards are compact** (about half the height): title row with commodity, status and date, the timeline beside the facts, a one-line cancelled notice (full text on hover), and the buttons in the card. A small "Matched: PO number" tag replaces the matched-on line.
- **Short chips everywhere:** ENP, EMD, IB, OB and TO beside shipment IDs; hover shows the full name. The Entity and Movement switches, drop-downs, exports, emails and reports keep the full words.
- **SCM Search:** new search-form and results-grid layout. An Advanced Search panel (labelled fields, Search, Reset, Save..., Add Fields), a Saved search list, Actions and View menus, quick filters (Status, Delivery, Mode), a sticky header, paging with 25, 50 or 100 rows. A **Columns** button lets each user tick columns on or off, drag or arrow them into order, and reset to default (18 columns to choose from; 11 shown by default). Column choices and saved searches are kept per user. Exports follow the chosen columns. The search logic and data are unchanged.
- **Redirect requests are easy to find:** a "Request a Redirect" button on the Redirects page (opens a shipment picker, then the request form), a Request redirect button in the header of the shipment window and on each Track and Trace card. For cancelled or delivered shipments the button is greyed out with the reason.

## 25 Dec 2026 (slots and overdue tiles)

- **Four new tiles** on Carrier Updates and Milestone Management: Overdue Pickup, Overdue Departure, Overdue Arrival and Overdue Delivery. Each filters the main table. A shipment overdue on two milestones counts in both. The existing tile is now "Overdue Updates (all)".
- **Delivery Slot Requests:** the Book a Slot tab is gone. "Book a slot" on a shipment in Shipments Waiting for a Slot opens a pop-up with the shipment details, the slot picker (or the day box for warehouses that do not use time slots), delivery details and the Request button. The pop-up closes after the request is sent.
- **Waiting list redesign:** four columns (Shipment, References, Delivery to, Goods) plus the Book button, most overdue first, a red mark and "Overdue by N days" for shipments past their expected date, a count line, and cards on phones.

## 25 Dec 2026 (carrier-added shipments)

- **Carriers can add a shipment that is not on the site** (Carrier Updates, a "Cannot find your shipment?" box at the top of the page with the "Add a Shipment Not Listed" button). Required: shipper and consignee names (free text), invoice number, mode, at least one of MBL/MAWB, HBL/HAWB or container number, and the Shipment Invoice file. Other documents can be added now or later. The carrier can edit its details until logistics verifies the shipment.
- The shipment gets a temporary ID `NEW-YYMM-nnnn` and the tag **Pending verification**. The carrier can record tracking updates straight away. Closing with the POD and carrier invoices open after verification.
- **Logistics is emailed** (every logistics user with the request form, or the To/CC list in Administration, Finance and payment, Carrier-added Shipments). The carrier gets an acknowledgement. Logistics sees a "Carrier-added to verify" tile on Milestone Management and a line in My tasks (High after 2 days).
- **Verification:** open the shipment, choose "Verify and complete" and fill in Entity, Movement Type, Shipment Type and item details (PO and item number). When all are filled in, the shipment gets its real ENP or EMD ID (the temporary ID stays as Previous ID), is no longer pending and the carrier is emailed. "Not valid or duplicate" cancels it with a reason and tells the carrier.
- Pending shipments have no Entity or Movement Type guessed. They are left out of invoice-pending figures and scheduled reports until verified.
- Access item "Carriers: add shipments that are not on the site yet" (on for Carrier Partner by default) and an on/off switch in Administration.

## 25 Dec 2026

- **Container types FCL 20FT and FCL 40FT** added (optional). Existing types are kept.
- **Pallets** field (optional, one number per shipment) on the request form, bulk upload (new `Pallets` column), edit window and Update Existing.
- **Control Tower:** new tiles **TEU Handled** (20ft types and FCL 20FT = 1 TEU, 40ft types and FCL 40FT = 2 TEU, times the number of containers; LCL = 0), **LCL Handled** (LCL shipments) and **Pallets Handled**. They count delivered shipments and follow the period, Entity and Movement filters. Shipments without a container type or pallet count add nothing.
- **Entity Comparison** has TEU, LCL and Pallets handled rows. Shipment exports and emailed reports have Container Type, TEU and Pallets columns after Movement Type.
- **Carrier Updates:** the tiles now filter the one main table. The Active-shipments dropdown and the separate list card were removed. "Clear selection" shows all.
- **Milestone Management:** the same tiles-only layout. The References column stays, and the Overdue, At risk and Free time tiles add their detail column to the table. The Show dropdown was removed.
- **Delivery Slot Requests:** carriers see status tiles; logistics and warehouse users see the status chips (they review in Delivery Management). The two are no longer shown together.

## 24 Dec 2026 (late)

- **Movement Type (Inbound / Outbound / Transfers)** is a required field on every shipment: request form, bulk upload (column `MovementType`), edit window, Update Existing, Data Quality, audit log, Control Tower strip, Entity Comparison table, a coloured chip beside the Entity chip, and a Movement column after Entity in every shipment export and emailed report. A Movement switch beside the Entity switch filters every page.
- **Renamed:** the old "Movement type" (Freight / Courier) is now **Service** (optional). Existing values were moved across.
- **Existing shipments** were set to Inbound and flagged in Data Quality (Low) for confirmation. Sample shipments got a mix of the three types.
- **Invoice types are configurable** (Administration, Finance and payment, Invoice Types): up to 11 own types plus Other. Add, rename, reorder, switch off, remove (a used type can only be switched off).
- **Fix:** "Describe the other charge" is greyed out until Other is ticked (hidden boxes were showing on several forms).
- **Logistics users can submit invoices on behalf of a carrier** from the shipment window, and see them under "Invoices I Submitted" on the Freight Audit page.
- **Visual polish:** softer shadows, glossy buttons, sidebar gradient, equal KPI tiles, striped rows, merged Control Tower filters, phone tables as cards, fade-in animation (respects reduced-motion). Light, Dark and Auto kept.
- **Live mode:** when shared (Supabase) storage is on, the demo bar and master-file dock are hidden.

## 24 Dec 2026

- **Freight Audit Team.** The old "Payment Party" setting is now the Freight Audit Team (Administration, Finance and payment). It takes a group mailbox or several addresses. The team does not reply by email.
- **Acknowledgement to the carrier.** When a carrier submits an invoice, the uploading user gets an acknowledgement email with a submission reference. The form has an optional "Also send the acknowledgement to" field (up to 5 addresses). If the Freight Audit email is held, the acknowledgement says the invoice is being processed.
- **Invoice status for carriers:** Received, Sent to Audit, Pending Payment, Paid. The audit team marks Pending Payment from the shipment window; Paid is set in Freight Audit.
- **Fix:** the Entity chip beside the reference preview on the Single Entry form now follows the selected Entity (EMD shows EMD) and disappears when no Entity is chosen.
- **Email schedules for all 16 reports** (Reports page). Pick who receives it (internal team, carrier, DC or logistics partner), how often (weekly, weekdays or daily), the time, To and CC. The email carries the report as an Excel attachment with Enphase and EMD together and an Entity column. A carrier, DC or partner schedule contains only that party's own shipments. Cost reports go to internal teams only. Reports with nothing to show are skipped and noted in the Email Outbox. Preview and Send now are on every schedule. Only Admin and users with Reports access can manage schedules. The three demo schedules were kept.
- **Invoice type tick boxes.** A carrier can tick several types on one invoice. Ticking Other asks for a description. Shipments with an invoice show "Add Additional Invoice".
- **Add user form:** the Carrier field is now a dropdown (A to Z) with "+ Add a new carrier…" at the end.

## Fix (21 Dec, later)
- The Entity chip no longer appears twice beside a shipment ID in tables (it was added once for the ID text and again after the ID became a link).

## Newest changes (21 Dec)
- **Shipment numbers now run through the calendar year, per Entity.** The ID is still `<ENP|EMD>-<YYMM>-<number>` with today's month, but the number is one running count per Entity for the whole year (for example `ENP-2612-1385` after `ENP-2611-1384`). It restarts at 1 each 1 January (`ENP-2701-0001`). Demo shipments are not counted, and a number is never reused.
- **Changing an Entity gives a new ID.** The shipment takes the next number for the new Entity using the current year and month (for example `ENP-2611-1384` becomes `EMD-2612-0042`). The old ID is kept as **Previous ID**: it is shown in the shipment window, stays searchable, works in old links, and is written to the audit log. Documents, invoices, slots and history move with it. The Edit window says this before you save.
- **New layout.** The top bar now ends with today and time, the profile, then **Help**. The **Entity switch** moved into the page title row on the right (the same spot on the first row of pages without a heading). Colours: slate for All, orange for Enphase, blue for EMD, with a thin outline in each colour before it is selected.

## Newest changes (16 Dec)
- **Entity Comparison** (Insights): Enphase and EMD side by side with a period selector (30, 90, 180 days, 12 months, all time; 90 by default), tiles, a head-to-head table and a monthly chart. Arrows compare with the period before. Freight cost rows (quoted, invoiced, cost per kg, cost per shipment) show only to roles that already have Freight Cost access. Roles with Analysis access get the page automatically.
- **Guidance.** A one-line tip appears the first time a user opens each page, with Got it and Turn tips off. `?` hints sit beside the main form fields. Press `?` (or the Help button) for a Help panel with the page tip and shortcuts. **Show tips** and **Comfortable spacing** switches are in the profile menu. Tips are remembered per user in their own browser.
- **Duplicate warnings.** Saving a shipment now warns, and always lets you save anyway, when an invoice, a PO and item, a tracking number or an open container already exists. The check covers both entities even when the Entity switch is set to one. Bulk upload adds the same notice for containers.
- **Smart defaults.** The form remembers the last carrier, warehouse and shipper per user. Entity is never pre-filled.
- **Copy as new request** in the shipment window, and after saving a shipment, with **Book a delivery slot** as the next step.
- **Compact look.** Tighter cards, headings and table rows by default (Comfortable spacing restores the roomier sizes), slimmer tiles with a coloured left edge, one border and corner style, banded table rows with a hover highlight and sticky headers.
- **Entity switch** is now a three-button control (All, Enphase, EMD) with a Help button beside it.

## Newest changes (15 Dec)
- **Entity (Enphase or EMD).** Every shipment belongs to one Entity. The Single Entry form starts with an Entity dropdown (required). Bulk Upload has a required `Entity` column in the template (Enphase or EMD, any capitalisation, ENP also accepted for Enphase); a row with a blank or unknown Entity is rejected with a clear message, a file without the column is refused, and all rows of one shipment group must share an Entity.
- **Shipment IDs** now start with the Entity code and the rest of the format is unchanged: `ENP-2612-0001` for Enphase, `EMD-2612-0001` for EMD, each with its own running number. The old `YC-` prefix is gone. Existing shipments were converted to `ENP-` (Enphase) the first time this version opens, together with their documents, invoices, slots, events and links. The old ID is kept as **Previous ID** and still works in search, links and bookmarks.
- **Entity can be edited** (Edit shipment, or Update existing by Excel). The ID then changes to the new prefix, the old ID stays searchable, and the change is written to the audit log. Stored document files are not moved, so their links keep working.
- **Entity switch** at the top right: All, Enphase or EMD. It filters every screen at once: tracking tables, calendars, Control Tower, Carrier Performance, Transit, Freight Commercials, Freight Trends, Freight Audit, Receipts Record, Reports and Spending by Project.
- **Entity chip** beside every shipment ID, and an **Entity column** in every export and report that lists shipments. The Reports themselves are unchanged.
- **Receipts** is now **Receipts Record**.
- **Settings tabs moved to the top row** of Administration (Master data, People and IDs, Finance and payment, Rules and alerts, Data and demo), so there is one row of tabs instead of two.
- **Scheduled reports merged into Reports.** The Reports page shows the downloads first and the email schedules below. The separate menu item is gone and old links land on Reports.
- **Search anywhere (Ctrl+K, or Cmd+K on Mac).** Type a shipment ID (old or new), container, HBL, invoice, PO, item or carrier and press Enter.
- **Empty tables** now say so, with a hint to clear a filter or change the Entity switch.
- Bulk upload problems are still downloadable as a file that now includes the Entity column.

## Earlier changes

A demo of a shipment control tower with sample data, hosted as a static page.

- `index.html` is the whole app.
- `users.js` is the list of people who can sign in (email, role, hashed password).
- `make-users.html` creates `users.js`, one user at a time or from a filled-in `users-template.csv`. Open it on your own computer, not from the website.

This is a demo with sample data. The sign-in is a gate for a demo, not real security: `users.js` is public, so use throwaway passwords and never enter real company information. Each person's data is kept in their own browser and is not shared with other people. The app runs on the real date and time, and the sample data is dated from the day it is first opened.

To share data between devices, run `supabase-setup.sql` once in a free Supabase project, then enter the project URL and public key in `make-users.html` and upload the new `users.js`. Without it, each device keeps its own copy.

## What this build can do
- **Users** (Administration, Users and roles): create Internal, Carrier, Warehouse, External Logistics Partner and Partner Executive users with phone and location. With shared data on, each gets a sign-in with a temporary password, and the person must choose their own at first sign-in.
- **Passwords**: My profile and Change password for everyone; an admin can Reset password or make a one-time Reset link; a partner can do the same for its own executives.
- **users.js**: Administration, Go live, Publish users to GitHub. Paste a fine-grained access token (Contents: Read and write, this repository only) once per session and every user change updates `users.js` for you. The token is never stored.
- **Roles and access**: View, Create, Edit and Delete per module (Shipments, Warehouse Operations, Freight Cost, Analysis, Users, Settings). Create profiles such as Finance, SCM, Warehouse Manager or Admin in one click.
- **External Logistics Partners**: linked to a shipper and/or receiver, with their own executives (My team). They see and work only on those shipments and cannot open warehouse operations, analysis, freight cost, Administration or Settings.
- **Warehouse type**: Distribution Center, Manufacturing Site, Research Center or Supplier, in the list, the filters and shipment creation.
- **Data backup** (Administration, Settings): Export all data as a ZIP of separate files or one JSON file, and Upload dump to restore everything, with a confirm summary first and a success summary after.

This is a demo with sample data. The sign-in is not real security: users.js is public and anyone with the shared database key can change its data, so use throwaway passwords and no real company information.


## Changes in this version (21 Nov)
- **SCM Search dates now sort properly.** Delivered and Planned Delivery sort by their own date, oldest to newest and then newest to oldest. Rows with no date in that column always sit at the bottom, ordered by their other date, so shipment-number order never takes over. The page opens on Planned Delivery, oldest to newest, with delivered shipments at the bottom.
- **ASN numbers are easier to edit in Receipts.** An empty ASN shows a Pending label with a + Add button. A recorded ASN shows as text with a pencil icon. Click either to get a box with Save and Cancel (Enter saves, Esc cancels). A wrong format shows its message in the cell. Hover a number to see who changed it and when. Clearing it returns the cell to Pending, and every change is audited. Roles without edit rights see text only.
- **A new ASN Pending tile** in Receipts (after RG Complete) shows the lines and shipments with no ASN. Click it to list them and fill them in. **Download ASN Pending (Excel)** gives a file with Shipment Reference and Item Code filled in and the ASN Number empty, ready to complete and upload.

## Fixes in this version
- The shipment window no longer collapses: the tab content now sits inside the window, so the window looks as it did before the tabs were added.
- **Chat and calls have been removed** from the application.

## Newest changes (20 Nov, later)
- **POD and the Closed state.** After a delivery is recorded, the carrier uploads the proof of delivery (a PDF, or several photos or pages combined into one PDF) from the update window. Uploading it closes the shipment. Shipments delivered before this change count as Closed. A Logistics Executive, Associate or Analyst can reopen a closed shipment with a reason, and the change is audited.
- **Carrier freight invoices.** A carrier can submit invoices only for Closed shipments, several per shipment (Handling, Storage, Duties or Other with free text). Each invoice has a number, date, value, type, the freight invoice PDF and a Quote Approval (PDF, image, or an .eml or Outlook .msg mail copy, which is turned into a print-style PDF). The documents are merged in this order: Freight Invoice, HBL/HAWB, Shipment Invoice, Packing List, POD, Quote Approval, compressed to stay under 5 MB (if it cannot fit, the carrier is told and nothing is sent). A missing document is skipped and logged. The carrier sees only their own invoices, never quotes or the total freight cost.
- **Automatic email to the Freight Audit Team.** Set the client code, each carrier's code and number and CC list, the Freight Audit Team addresses and the default CC list in Administration, Settings. The subject is {Client Code}_{Carrier Code}_{Carrier Number}_Freight Invoice_{Invoice Number}. If anything is missing the invoice is still accepted and the email is held, then sent automatically once the setup is complete. The merged PDF shows in the shipment's Documents tab with its invoice number and type. Emails are recorded on the Email Outbox screen until your company's email service is connected.

## Changes before that
## Newest changes (20 Nov)
- **Role Type and Role ID.** Every role has a type (Internal or External) and a unique Role ID, set in Administration, Settings, People and IDs. The users table shows Role Type, Role ID and Status, and can be filtered by type and by Role ID. Built-in role types are fixed; roles you create can be Internal or External.
- **Warehouse Lead** is a new Internal role (WHL-01) in charge of several warehouses. It sees only the warehouses assigned to it, can manage delivery slots and view receipts, and has no freight cost access. Set its warehouses in Users and roles.
- **Settings has five tabs:** Master data (client code, carriers with code, number and CC list, the project list, a warehouse summary and the carrier names), People and IDs, Finance and payment (payment party To and default CC), Rules and alerts, and Data and demo. Warehouses are still set up in Administration, Warehouses.
- **Milestone labels (view only).** On screen: Pickup (Supplier), ETD (Port), ETA (Port) and Final Destination Delivery. Reports, exports, emails and PDFs keep the original terms.
- **Project Name** (optional) on shipments and quotes, with a project list that stops two spellings, a Project filter on the Shipment Monitor, search by project, and quoted, invoiced and paid totals per project in Freight Commercials.
- **ASN numbers, item by item,** in Receipts: type one in the table, or upload a file with three columns (Shipment Reference, Item Code, ASN Number) with a preview and error rows. ASN shows in the shipment history and is searchable.
- **Delivery slot booking** lists shipments as HBL | Container | Warehouse | Shipment | Invoice and searches all five (and the project).
- **The shipment window has three tabs:** Summary (the window as before, with the complete history under it: filters, search, manual remarks and the items with ASN), Documents (by category, versions, upload) and Messages (visibility by group, replies, mentions, attachments up to 300 KB, unread count and notices). The address keeps the tab, for example #ship=SHP-0001&tab=documents.
- **SCM Search** (Operations): one search box plus advanced filters across item, PO, invoice, shipment, HBL, container, shipper, consignee and project. Delivered shipments show the actual delivery date; others show the planned date and TBA. Sorting, paging and CSV and Excel export. Only a role called SCM has it to begin with; give it to other roles in Role Access.
- **Limits:** role checks and message privacy are enforced in the app, not in the database, until real sign-in exists. Emails are recorded on the Email Outbox screen, not sent.

## Changes before that
## Newest changes (15 Nov)
- **At risk, in plain words.** The shipment window has a "Why it is at risk" panel with the level (High or Medium), one short line per warning sign (planned delivery may be too early, no update for N days, free time running out) and a one-line suggestion. Status labels read "In transit" and "At risk: High". The Shipment Monitor shows the short reason under the status, and the At risk tile list has Level and Why columns.
- **Control Tower, All milestones.** The Milestone dropdown starts with All milestones (the starting choice, remembered per device). The calendar counts every milestone; the Overdue and Due-on-day lists have a Milestone column, quick filter chips and a count of milestones and shipments.
- **Carrier Performance, compare.** Mode, Shipment type and Nature filters take several choices. The Month by Month chart can compare Carriers, Modes, Shipment types or DG and Non-DG (up to 6 as grouped bars with a legend, more as a table), with a Top 5 button and a table of the figures.
- **Shipment Monitor, Show References** switch (off to begin with, remembered): adds a References column (Inv, MBL, HBL, Cont). The search also finds HBL, MBL, invoice and container.
- **Warehouse lists are in A to Z order** everywhere. A user's warehouses are saved in that order.
- **Roles.** Profiles are now Roles. Create a New Role (name, start from, description), Set Access, Rename, Duplicate and Delete. The add-user form has "Create a new role..." and returns with the new role selected. A role sees every shipment, and its access can be changed at any time.

## Changes before that
## Newest changes (14 Nov)
- **Two kinds of External Logistics Partner.** A partner works by **shipper** or by **receiver**, never both (the kind is whichever list is filled in; saving both is refused in the add form and the user upload). A shipper partner adds and edits shipments only from their shippers, to any receiver. A receiver partner adds and edits shipments only to their receivers (several allowed), from any shipper, and the warehouse is filled in from the receiver. Partner Executives follow their partner. The same rule applies in the entry form, bulk upload (a row outside it is rejected with the reason; a warehouse not in the list is rejected), Edit Shipment, and what the partner can see. The Shipment Requests bulk tab shows what a partner may upload, with a downloadable list of allowed values. Partners who already have both lists, or none, keep the old behaviour, and a banner in Administration, Users and roles lists them so you can choose.
- **Receiver names by warehouse** (Administration, Warehouses, and in the warehouse export and upload): list the receiver name(s) delivered to each warehouse. This drives the warehouse that a receiver partner's form fills in.
- **Shippers and receivers are picked from dropdowns** (search, Select all, Clear, Add a new name) in the add-user form and the users table, and names typed in another spelling take the existing spelling. In the add form, "Works by" Shipper or Receiver opens the matching list and locks the other.
- **Who entered each shipment** is now recorded (person, role, company, date). Partners have **Entered by Us** (their whole company) and **Entered by Others** tabs on Shipment Requests, each with counts. Shipments from before this change show Not recorded. The Shipment Monitor has an Entered By column and filter.
- **Redirects** (new page under Deliveries, and a button on every shipment that is not delivered or cancelled). Only Logistics Executives, Associates and Analysts can redirect or approve; Partners, Partner Executives and the Warehouse Team can request a redirect, and logistics approves or rejects it. A Manager can view. Choose the new warehouse, a reason (grouped: Documents, Warehouse, Goods, Commercial, Regulatory and transport, Other) and optionally a new expected delivery date. A redirect changes the destination and receiver, cancels any slot booked at the old warehouse, and emails both warehouses, the carrier and the partners affected. A bulk redirect lets logistics move many shipments (for example for maintenance or a PI audit) with a preview first. The shipment shows a Redirected badge and history, and the Redirected Shipments report (Analyst and Manager) lists every redirect and request.

## Changes before that
- **Carrier names.** Every carrier has one official spelling, and FedEx is the only spelling of that carrier: FEDEX, fedex, Fed Ex, Fed-Ex, Federal Express, FedEx Express and FedEx Freight all become **FedEx**. Any other name that matches an existing carrier apart from capitals, spaces or hyphens takes the most used spelling. This applies in the entry form, the edit window, bulk upload, milestone upload, quotes and the carrier field when adding users. The list of official names and other spellings is in Administration, Settings, Carrier Names. An administrator is offered a one-time cleanup of existing data (with a backup download first) when different spellings are found, and it can be run from the same card.
- **Carrier Updates, Incoming Shipments and Milestone Management** show a compact calendar that is always on the page (about 500 px wide, with the selected day's list beside it on a desktop and under it on a tablet or phone). Day cells show small coloured counts (green done, red overdue, yellow due today, blue upcoming), with the words on hover. Carriers choose **Table | Driver view** for the list below it.
- **References** now run Inv, MBL, HBL, Cont everywhere (Milestone Management, Carrier Updates, the calendar day lists, driver cards), and the Shipment column leads with the shipment number.
- **Sidebar:** the logo and company name stay fixed at the top while only the menu scrolls (on desktop, in the collapsed strip and in the phone drawer).
- **Receipts:** the sidebar item and the page heading now say Receipts. Inside the page the RG wording is unchanged.

## What was in the previous releases
- **Calendar colours.** On Control Tower Overview a day shows a coloured count for each state: **green** done (including anything completed today), **red** past and still open, **yellow** due today and still open, **blue** upcoming. The day is tinted by the most urgent state, and a legend sits under the calendar.
- **Calendars for carriers, warehouses and partners.** Carrier Updates has a Calendar button showing all four milestones of the carrier's shipments. Delivery Management has an **Incoming Shipments** tab with a Table (separate Shipment, Invoice, MBL, HBL and Container columns) and a Calendar for the user's warehouses. Milestone Management has a Table and Calendar toggle, which gives a Partner Executive a calendar of their shippers' shipments. Tap a day to see its shipments.
- **Driver view** cards show HBL, MBL, Container and Invoice.
- **Delivered To** column (warehouse code and city) in the Shipment Monitor, Milestone Management and Carrier Updates.
- **Tap to open.** Every shipment number, HBL, MBL, container and invoice number shown in a table or card is tappable and opens that shipment (a carrier gets its update window). It works with the keyboard too.
- **Users and roles:** Download Template (Excel with a Help sheet, or CSV) for people to fill in, and Upload New Users. In the add-user form, fields that do not apply to the chosen user type are greyed out and locked, and Warehouses is a dropdown with tick boxes. (The list boxes in the table of existing users are unchanged.)
- **Carrier Performance** now has one simple "Month by Month" bar chart: pick the measure and All carriers or one carrier. Green bars meet the target, red bars miss it.

## What was in the previous release
- **Four document upload fields** on the shipment entry form and in the shipment details: Shipment Invoice, Packing List, BL / HAWB / AWB and Others (with a description). Several files per field, each file gets the type of its field, and a checklist shows which of the three key documents are attached. The carrier invoice stays in Freight Audit.
- **Milestone Management** shows the HBL first with the internal reference small, a compact References column (MBL, invoice, container, with +n for several), a search box, and a Show Reference Numbers switch. Carrier Updates has the same. Download Overdue now has HBL, MBL and Container Number instead of Tracking Number, and the upload finds a shipment by HBL or MBL when the Shipment Reference is empty (an HBL on two shipments is rejected, never guessed).
- **Delivery slots by warehouse type.** Distribution Centers keep the slot grid. For Manufacturing Sites, Research Centers and Suppliers the carrier requests a delivery day (with an optional second choice and a preferred time of day), and the receiving team confirms the date and time, proposes another date or time, or rejects it. Slot settings and blocked slots show only for Distribution Centers. Requests already made are unchanged.
- **Hamburger menu.** On phones and tablets the menu is a drawer that opens showing the section headings; tap a heading to see its pages, one section at a time. On desktop the same button collapses the sidebar to an icon strip (remembered per device).
- **Settings section** holds Administration (Logistics Manager and Logistics Analyst by default, extendable in Role Access). The old "Commercial and Access" section is now **Freight Cost**.
- **Headline-style capitalisation** for every tile title and table heading, and for the headings of the report downloads (units such as kg stay lowercase, and phrases such as Picked Up and Log In are handled). The Daily Status Report keeps your template's headings exactly.

## Stabilisation release (read this before going live)
- **Much faster pages with lots of data.** A check that ran on every page was repeating work once per shipment. At 1,000 shipments the slowest page went from 2.5 seconds to 0.5; at 2,000 shipments from 9.6 seconds to 1.3.
- **Live Mode** (Administration, Go Live). Turn it on when real work starts. It hides the demo date, Preview as, Reset demo data, the demo guide and every Load sample history button, and sample history can no longer be loaded. Turn it off to bring them back.
- **Company time zone.** "Today" now follows the company time zone, Asia/Kolkata by default, so the header date and the app's date agree at all hours (before, between midnight and 05:30 in Chennai the app counted the previous day). To change it, add "timezone":"Asia/Kolkata" (any zone name) to your users.js. Warehouse local times and scheduled reports still use the true UTC moment.
- **Shipment Monitor switches** can no longer trap you: they stay visible when nothing matches, the empty message says why and has a Clear Filters button, each switch shows how many shipments it would show, and there is one Delayed only control.
- **Phones:** the Add item line row on the entry form is two columns on a phone and three on a tablet, so the fields are usable.
- **Damaged saved data:** if the data saved in the browser cannot be read, a red message stays on screen, a copy of the damaged data is kept on the device, and it can be downloaded.
- **Data Size card** (Administration, Go Live) shows how much data you hold against the roughly 5 MB browser limit.
- **Safer downloads:** CSV cells that start with = + - or @ can no longer run as Excel formulas.
- **Double-clicking Upload** no longer attaches a document twice.
- **Permissions** are now also checked inside the Go Live group, Remove logo, Remind all, and sample history actions.
- **Screen reader labels** added to the monitor status filter, the user form, and others.

## New in this version
- **Carrier Performance is cleaner.**
  - The cluttered "On-Time Delivery and Pickup by Carrier" chart and the 15-line monthly chart are replaced by **Monthly Trend by Carrier**. Choose the measure (on-time delivery, on-time pickup, or shipments delivered), the carriers to compare (Top 5 by default, with All and None), a From and To month, and whether to show all carriers combined. View it as a chart (each carrier has its own colour and its name at the end of the line) or as a table with green and red cells against the target. Months with fewer than 3 shipments for a carrier are shown hollow in the chart and marked * in the table, so one late shipment does not look like a collapse. With fewer than 3 months in view it opens as a table.
  - A new tile, **Picked up on time**, shows the share of shipments picked up on or before the planned pickup date. Click it to see the shipments with planned and actual pickup and how early or late.
  - The **Carrier Scorecard** has a Pickup on time column (shown for information; the Score is unchanged), and so does the Carrier Scorecard report.
  - **Data Quality** flags a carrier name spelled two ways (for example FedEx and Fedex), without changing your data.
- **RG is now tracked for every PO and item line.** The RG Pending page shows, for each line, the HBL, MBL, invoice number, container, PO number, item number, quantity and the **required milestone** (In-Transit RG, Final RG, or Final RG only for DAP and DDP), with the received quantity for each milestone.
  - One shipment can have several RG numbers, and one RG number can cover several lines or POs of the same shipment.
  - A line can be received in parts: each RG has its own quantity, and the milestone is complete when the full quantity is received.
  - Mark a line **NA** with a remark when no RG is needed. NA needs no RG number or date and counts as complete.
  - Tick lines of one shipment and choose Record RG, or use the shortcuts for all lines or all lines of one PO.
  - The same RG number on two shipments asks for confirmation first (it is normally used on one shipment).
  - The RG Pending Report is now one row per pending line, with columns to fill in (RG number and date, quantity, TO, PL#, remarks) for each milestone. Type NA with a remark for lines that need no RG. Upload it back on the RG page; a preview shows what it understood before anything is saved. Repeating an RG number on several rows makes one RG.
  - The Monthly RG Accrual report is one row per line of each RG, with its quantity. NA lines are left out.
  - RG records from the earlier version convert automatically to cover every line of the shipment at its full quantity.
- **Duplicate shipment invoices are refused.** If the same shipper has already entered an invoice number on another live shipment, the new entry is rejected (single entry, bulk upload, and Edit Shipment). Spaces, dots, hyphens, slashes and capitals are ignored when comparing. The same invoice number from a different shipper is accepted, and a cancelled shipment's invoice number can be used again. Many item lines on one shipment can share an invoice number. Existing duplicates are not deleted; they appear in Data Quality as "Duplicate invoice number".
- **Freight Audit upload.** On the Freight Audit page, Download Template gives the Pending Invoices Report with fillable columns (Carrier Invoice No., Invoice Date, Freight Charge, Additional Charges and type, Payment Status, Payment Date, Hold and reason, Remarks). Fill it in and use Upload Invoice Details. Shipments are found by HBL, then MBL, then internal reference. One invoice covers one HBL, and a second invoice on the same HBL goes on another row. A row with only the invoice number and Paid with a date marks an existing invoice paid. The Payment Pending Report also has Payment Status and Payment Date columns for marking invoices paid. A preview shows new, updated, marked-paid, blank and problem rows before anything is saved, and problem rows can be downloaded.
- **Freight Audit, rebuilt.** Shipments are found by their MBL and HBL numbers (the internal reference is shown small underneath), and both are searchable and in every export. Five tiles show shipments, invoices and a USD value: Delivered, Invoice Pending (estimated payable from the selected quote), Payment Pending, On Hold and Paid (invoice totals, freight plus additional charges). Also: quote versus invoice variance with an over-quote flag, aging of pending invoices and payments, payment terms with an overdue flag, a carrier summary, a monthly value chart, several invoices per shipment, On Hold (dispute) with a reason, a carrier invoice copy attachment, bulk Mark Paid and export, email reminders to carriers (queued in the demo outbox, no amounts), filters by period, carrier and mode, and settings for payment terms, tolerance and reminders. A new Freight Audit Register report is on the Reports page.
- **One shipment can hold several item types.** Set the type on each item line; the shipment shows as Mixed, and Shipments by Type has a Mixed group. Bulk upload no longer rejects rows of one shipment that have different types.
- **A blank PO number is no longer an error.** It is flagged PO Missing, listed in Data Quality and My Tasks, shown as a badge, and available as a PO Missing Only switch above the monitor.
- **Container types** are now 20GP, 20RF, 40GP, 40HC, 40RF and LCL (a dropdown on the entry form and in Edit Shipment). Old 20FT and 40FT values convert to 20GP and 40GP automatically. For reefer containers (20RF, 40RF) an optional set point (-40 to 40 C) can be entered; it can be left empty.
- Layout fixes: mode labels fit in the by-mode lists, no sideways scrolling on tablets, dates and units stay on one line, calendar buttons fit, wide tables show a shadow when more content is off-screen, and the Master file box starts as a small bar.
- **Shipment modes** are now Ocean, Ocean+Rail, Ocean+Truck, Air, Courier and Truck, each with its own icon. Existing Sea and Road shipments, saved data, backups and uploads are converted automatically (Sea becomes Ocean, Road becomes Truck). Container, free-time and CBM rules follow the mode: all three Ocean modes behave like ocean freight, Courier like Air for CBM, and Courier and Truck have no free-time tracking.
- The Reports page is laid out in groups with a featured Daily Status Report card and an icon for each report.
- **Reports page** (Insights): the Daily Status Report in your DSR template layout (34 columns), plus the shipment register, overdue milestones, shipments at risk, free time, delivery schedule, slot requests, data quality, carrier scorecard, Pending Invoices, Payment Pending, freight spend, RG Pending and the Monthly RG Accrual. Excel or CSV. The Daily Status Report lets you tick several years, quarters, months and statuses, choose whether the period follows the pickup date or the delivery date, and choose whether open shipments always show. Which role can download which report is set in Administration, Role Access, Report Access.
- **Freight Audit** (Commercial and Access): delivered shipments where your company pays the freight. Record actual freight cost, carrier invoice number and remarks; status Invoice Pending, Payment Pending or Paid.
- **RG Pending** (Operations, Logistics Analyst by default): DAP and DDP need only a Final RG after delivery; other terms need an In-Transit RG (with optional TO and PL#) once in transit, then a Final RG. Download the pending report, fill it in, upload it back.
- **Track & Trace access** is now editable per role (Role Access).
- Quick-filter switches above the monitor: Missing Docs only, Delayed only, Pending RG only.
- Account menu: Compact Table Rows, and Theme (match device, light or dark).
- Titles and subheadings use headline-style capitalisation.
- Optional shipping documents with a Missing Docs badge (run supabase-storage-setup.sql once for shared storage), and a Quotation ID on quotes.
- Sidebar sections open and close; profile, password, problem report and sign-out are in the avatar menu at the top right.
