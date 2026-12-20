# Cafe Ron: a shift management system for a small cafe

A full shift management system for a cafe with 10 employees: scheduling, availability, shift swaps, tasks, end-of-shift reports and labor cost, with separate permissions for the manager, the shift lead and employees. I defined and designed the product and built it with Claude, which wrote the code. The interface is in Hebrew, right to left, and works on phones and computers.

## The problem

In a small cafe, schedules live in WhatsApp groups and Excel. Swap requests get lost, employees go over their hour limits, and the manager has no view of what each shift costs compared with what it brings in.

## The goal

One place where the manager builds and publishes the schedule, employees submit availability and requests, and the shift lead reports at the end of every shift, so the numbers update on their own.

## Users and permissions

| User | What they need | What they see and do |
| --- | --- | --- |
| Manager | A schedule with no gaps, and control over costs | Everything: schedule, approvals, wages, reports, labor cost dashboard |
| Shift lead | A well-run shift | Opening and closing tasks, end-of-shift report, team announcements |
| Employee | To know when they work and to ask for changes | Their own shifts, availability, swap requests, messages to the manager |

## What it does

- **Drag-and-drop scheduling** with warnings when someone is scheduled outside their availability or over their hour limit, plus auto-fill for open shifts.
- **Availability and swaps** that employees submit and the manager approves or rejects.
- **Publishing the schedule** to the team, and copying last week's schedule in one click.
- **Shift tasks:** fixed checklists for morning and evening, and one-off tasks for a specific employee.
- **End-of-shift report:** attendance, late arrivals, revenue, tips and incidents.
- **Dashboard:** labor cost as a percentage of revenue by day and by week, and trends over months.
- **Messages:** private messages between an employee and the manager, and team announcements from the shift lead.

## Product decisions

1. **Three permission levels, not two.** As the team grew, the shift lead got tools of their own (tasks, reports, team announcements) without seeing wages.
2. **The report is written at the end of each shift, not at the end of the month.** That way labor cost is calculated from real numbers the same day.
3. **Warn, don't block.** The system flags hour and availability conflicts, but the decision stays with the manager.
4. **Permissions enforced in the database.** An employee can't read wage data even by going around the screen.

## How I worked

- I wrote a requirements document and built the system in rounds with Claude: I defined what was needed, tested each version and fixed what didn't work.
- I added features as needs came up: the shift lead role, tasks, team announcements and the cost dashboard.
- Claude wrote the code. I defined the product, made the decisions and checked the result.

## Connection to ERP work

The same skills I use on SAP projects went into this one: mapping a business process, defining roles and authorizations, deciding which numbers a manager needs (labor cost against revenue), and testing each round against the requirements.

## Result

A working system tested with six months of demo data: 10 employees, about 30 weeks of schedules and dozens of shift reports. In the demo, labor cost comes to about 24% of revenue. The data is made up, and the system hasn't been used in a real cafe yet.

## About the code

[index.html](index.html) is the whole app: one page built with Preact and htm. It runs as a Claude artifact and uses Claude's built-in database and sign-in, so opening the file on its own shows a message that those services are missing. The demo data lives in that database, not in this file.
