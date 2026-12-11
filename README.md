# Ontology Starter

A one-page ontology template for data teams, plus a small sample database for trying it.

An ontology is your business's things, how they connect, and the rules that apply, written down so people and AI tools read them the same way. Ask an AI tool "how many active customers do we have?" without one and it has to guess what "active" means. Give it one page that says, and it doesn't.

![Customer places Order contains Product](./images/ontology-diagrams-01.png)

## What's here

| Path | What it is |
|---|---|
| `templates/ontology-starter.md` | The blank one-page template, plus a prompt for drafting one with Claude Code |
| `examples/ontology.md` | A filled-in example for the sample database |
| `data/build.sql` | Builds the sample DuckDB database: accounts, contacts, orders, products, subscriptions |
| `scripts/setup_workspace.sh` | Builds a fresh folder holding only the database |

## Try it

You need [DuckDB](https://duckdb.org/docs/installation/) and [Claude Code](https://docs.anthropic.com/en/docs/claude-code/overview) (a paid Claude plan).

```bash
git clone https://github.com/kyle-chalmers/ontology-starter.git
cd ontology-starter
scripts/setup_workspace.sh ~/shop-analytics
cd ~/shop-analytics && claude
```

1. Ask: `How many active customers did we have as of November 30, 2026?` Note the answer and how Claude decided what "active" means.
2. Copy `examples/ontology.md` into `~/shop-analytics/` and ask again.
3. Check it yourself. Under the example's definition the answer is **6** (account IDs 1, 2, 4, 9, 10, 12):

```sql
SELECT a.account_id, a.account_name
FROM accounts a
WHERE EXISTS (
  SELECT 1 FROM orders o JOIN contacts c USING (contact_id)
  WHERE c.account_id = a.account_id
    AND o.status = 'completed'
    AND o.order_date BETWEEN DATE '2026-09-02' AND DATE '2026-11-30'
)
ORDER BY 1;
```

## Start your own

Copy `templates/ontology-starter.md` next to your own data and run the prompt at the bottom of it. Treat the draft as a list of questions for the people who own each definition. The rules only count once a person has agreed to them.

You may not need one yet. If a single dashboard already owns your key metrics and nobody asks an AI tool about them, a metric definition in your semantic layer may be enough.

## Further reading

- Tom Gruber, [A translation approach to portable ontology specifications](https://tomgruber.org/writing/ontolingua-kaj-1993/) (1993), the "explicit specification of a conceptualization" definition
- Natalya Noy and Deborah McGuinness, [Ontology Development 101](https://protege.stanford.edu/publications/ontology_development/ontology101.pdf)

Made for the [Kyle Chalmers | Data + AI](https://www.youtube.com/@kylechalmersdataai) channel.
