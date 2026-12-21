# Global Shipment Control Tower

A live demo of a shipment control tower for global logistics: track every shipment from supplier to warehouse, manage carriers, delivery slots, receipts and freight cost, and report on all of it. It runs entirely in the browser from one page and uses sample data.

> **Demo only.** The sign-in is a gate for a demo, not real security. Use throwaway passwords and never enter real company information. See [IT-HANDOVER.md](IT-HANDOVER.md) for what is and is not production-ready.

![Control Tower Overview](docs/01-control-tower.png)

## What it does
| Area | Highlights |
|---|---|
| **Entities** | Enphase and EMD in one tool. IDs start with `ENP` or `EMD`. A top-bar switch filters every screen, and every export carries an Entity column. |
| **Operations** | Track & Trace, Shipment Requests (single entry, bulk upload, update existing), Milestone Management, Data Quality, Receipts Record, SCM Search. |
| **Deliveries** | Delivery slot requests and management, warehouse operations, redirects. |
| **Insights** | Control Tower Overview with calendar, Carrier Performance, Transit Analytics, Reports (16 downloads plus email schedules). |
| **Freight cost** | Quotes, invoices, Spending by Project, Freight Trends, Freight Audit with aging. |
| **Administration** | Users and roles, role access, warehouses, email outbox, audit log, branding, settings, go-live checklist. |
| **Entity Comparison** | Enphase and EMD side by side: shipments, on-time delivery, transit days, weight and (for roles with Freight Cost access) quoted and invoiced freight, cost per kg and per shipment, with arrows against the previous period. |
| **Guidance** | A one-line tip on a user's first visit to each page, `?` hints on form fields, and a Help panel (press `?`). Tips can be turned off in the profile menu. |
| **Everywhere** | Search with Ctrl+K, copy a shipment as a new request, duplicate warnings (PO, invoice, container) that never block, remembered carrier, warehouse and shipper, a compact layout with a Comfortable switch, documents on every shipment, change history, role-based access, light and dark themes. |

## Screens
| | |
|---|---|
| ![Track and Trace](docs/02-track-and-trace.png) | ![New shipment with Entity](docs/03-new-shipment-entity.png) |
| ![Bulk upload](docs/04-bulk-upload.png) | ![Reports](docs/05-reports.png) |
| ![Carrier performance](docs/06-carrier-performance.png) | ![Settings tabs](docs/07-settings-tabs.png) |
| ![Entity comparison](docs/09-entity-comparison.png) | ![Entity filter](docs/08-entity-filter-emd.png) |

## Shipment IDs and Entities
- `ENP-2612-1385` is an Enphase shipment, `EMD-2612-0042` an EMD shipment: Entity code, year and month, then a running number.
- Each Entity has its own running number for the whole calendar year. It restarts at 1 each 1 January (`ENP-2701-0001`).
- Entity can be changed later. The shipment gets the next ID for the new Entity, and the old ID stays searchable as the **Previous ID**.
- **Bulk upload:** the template has an `Entity` column (Enphase or EMD) on every row.

## Files in this repository
| File | Purpose |
|---|---|
| `index.html` | The whole application. |
| `users.js` | Who can sign in (email, role, hashed password). Created by `make-users.html`. |
| `make-users.html` | Creates `users.js` one user at a time or from `users-template.csv`. Open it on your own computer, not from the website. |
| `users-template.csv` | Template for adding many users at once. |
| `supabase-setup.sql`, `supabase-storage-setup.sql` | Run once in a Supabase project to share data and documents between devices. |
| `IT-HANDOVER.md` | Architecture, limits, security and go-live steps for the IT team. |
| `CHANGELOG.md` | What changed in each version. |
| `docs/` | Screenshots used on this page. |

## Publish it on GitHub Pages
1. Put these files in a repository (keep your own `users.js`).
2. **Settings, Pages**: choose the `main` branch and the root folder, then Save.
3. Open the address GitHub shows (`https://<user>.github.io/<repo>/`) and sign in.

To share data across devices, run the two SQL files in a free Supabase project, enter its URL and public key in `make-users.html`, and upload the new `users.js`. Without it, each browser keeps its own copy.

## Updating from an earlier version
Replace `index.html` (and this README) on GitHub, keep `users.js`, and ask everyone to refresh the page once (Ctrl+Shift+R). The first time the new version opens, existing shipments are converted to the Entity ID style automatically. If you use shared data, open the new version on one device first and let it finish syncing before others reopen the page.
