# Ontology: sales database

The things this business tracks, how they connect, and the rules that apply. Read this before answering a business question about this data.

## Things

| Thing | Table | What it means here |
|---|---|---|
| Customer | `accounts` | A business that buys from us. One account is one customer, however many people order for it. |
| Contact | `contacts` | A person at a customer who places orders. Not a customer on their own. |
| Order | `orders` | One purchase, placed by a contact on behalf of their customer. |
| Product | `products` | Something we sell. |
| Subscription | `subscriptions` | A recurring billing plan on a customer. |

## How they connect

- A **Customer** has one or more **Contacts**.
- A **Contact** *places* **Orders**. Every order belongs to exactly one customer, through its contact.
- An **Order** *contains* one or more **Products** (`order_items`).
- A **Customer** may hold **Subscriptions**.

## Rules

- **Active customer** (sales definition, used for all customer counts): a customer with at least one order with status `completed` dated within the 90 days ending on the reporting date, inclusive. Refunded and cancelled orders do not count.
- Count customers by `account_id`, never by contact. Two contacts at one account are one customer.
- `accounts.crm_status` is set by hand by sales reps and is often out of date. Do not use it to decide whether a customer is active.
- An active subscription means a customer is being billed (billing's view). It is not the same as an active customer.
- Orders dated after the reporting date are out of scope for that report.

## Open questions

- Support counts any customer with a contact on file as "active". If a report is for support, confirm which definition they want.
