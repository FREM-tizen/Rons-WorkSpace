# Cafe Ron: a shift management system for a small cafe

A full shift management system for a cafe with 14 employees: scheduling, availability, shift swaps, a floor map with table reservations, tasks with reminders, end-of-shift reports, labor cost, exports and sample payslips, with separate permissions for the manager, the shift lead and employees. I defined and designed the product and built it with Claude, which wrote the code. The interface is in Hebrew, right to left, and works on phones and computers.

## What it looks like

All names and numbers in the screenshots are made up.

**The manager's schedule.** Drag and drop, with warnings for missing staff, shifts without a cook, availability and hour limits.

![Weekly schedule with morning and evening shifts, color-coded employees and warnings](images/schedule.png)

**A swap waiting for the shift lead.** The lead approves it, the schedule updates and the manager gets a message.

![Swap request in the shift lead's view with approve and decline buttons](images/swap-approval.png)

**The floor map.** Each shift, the lead decides who works in which area and who is responsible for which tables. Reserved tables show the time and the number of guests.

![Floor map of the cafe with the entrance, kitchen, counter, hall, window area and patio, the employee responsible for each table, and a list of reservations](images/floor-map.png)

**The manager's dashboard.** Labor cost against revenue by day, with export to Excel, Word and PDF.

![Dashboard with monthly revenue, wages and profit, and daily labor cost bars](images/dashboard.png)

**Documents.** Sample payslips with who has opened theirs, monthly hours for the accountant, and form 101 tracking.

![Documents page with sample payslips per employee and whether each was viewed](images/documents.png)

**The employee's view on a phone.** Hours this week, their own shifts and swap requests. No one else's pay is visible.

![Three phone screens: home, schedule and swaps](images/employee-phone.png)

## The problem

In a small cafe, schedules live in WhatsApp groups and Excel. Swap requests get lost, employees go over their hour limits, and the manager has no view of what each shift costs compared with what it brings in.

## The goal

One place where the manager builds and publishes the schedule, employees send their requests, and the shift lead handles changes in their own shift and reports at the end of it, so the numbers update on their own.

## Users and permissions

| User | What they need | What they see and do |
| --- | --- | --- |
| Manager | A schedule with no gaps, and control over costs | Everything: schedule, each employee's availability, exceptions, wages, reports, labor cost dashboard, exports and documents |
| Shift lead | A well-run shift | Swap approvals and staffing changes in the shifts they lead, who covers which area and tables, reservations, opening and closing tasks, end-of-shift report, team announcements |
| Employee | To know when and where they work, and to ask for changes | Their own shifts, area, tables, reservations and tasks, swap requests, their own payslips, team messages, a direct line to the manager |

## What it does

- **Drag-and-drop scheduling** with warnings when someone is scheduled outside their availability or over their hour limit.
- **Availability in each employee's card:** the manager sets the days and hours each person can work. Auto-fill staffs open shifts from it, keeps to weekly hour limits and one shift a day, and spreads weekend shifts fairly.
- **Swaps handled by the shift lead:** a request goes to the lead of that shift, who approves it or changes the staffing directly. The schedule updates, and the manager gets an automatic message and can undo the change.
- **Exceptions go to the manager:** a replacement who is unavailable, over their hour limit or already working that day, a lead's own request, or a request left unanswered for 24 hours.
- **Floor map:** the lead picks a person, then an area or a single table, or starts from a suggested split and adjusts it. Tables no one is covering are listed, and each employee sees their own area and tables. The manager can move, add or remove tables and rename areas.
- **Table reservations:** the manager and shift leads enter the name, time, guests, tables and what to prepare. The app warns when there aren't enough seats or a table is booked twice within two hours. The home page sums up today and tomorrow, so the team can get ready.
- **A cook in every shift:** auto-fill places a lead and a cook before anyone else, and the schedule warns about shifts left without one. The manager can mark a shift that doesn't need a kitchen.
- **Publishing the schedule** to the team, and copying last week's schedule in one click.
- **Shift tasks with due times:** fixed checklists for morning and evening, and one-off tasks. If something is still open 20 minutes before the shift ends, the shift lead gets a reminder in the app.
- **End-of-shift report:** attendance, late arrivals, revenue, tips and incidents.
- **Dashboard:** labor cost as a percentage of revenue by day and by week, and trends over months, with export to Excel (with working formulas), Word and PDF.
- **Messages:** private messages between an employee and the manager, team announcements from the shift lead, and a festive "employee of the month" post from the manager, with a reminder at the end of each month.
- **Documents:** sample payslips built from the hours worked, which each employee can open and save as PDF, an Excel file of monthly hours for the accountant, and tracking of who has handed in form 101 (Israel's yearly employee tax card), with reminders.

## Product decisions

1. **Three permission levels, not two.** As the team grew, the shift lead got tools of their own (tasks, reports, team announcements, and later swaps) without seeing wages.
2. **The report is written at the end of each shift, not at the end of the month.** That way labor cost is calculated from real numbers the same day.
3. **Warn the manager, route the lead.** The manager sees hour and availability conflicts as warnings and decides. A shift lead can make clean changes alone, and anything that breaks a rule goes to the manager.
4. **Decisions close to the shift, with a record.** Everyday swaps don't wait for the manager, but every change is reported and can be undone. Pay, personal matters and complaints still go straight to the manager.
5. **Track documents, don't replace payroll.** Real payslips have legal rules on what they show and how they are delivered, and an electronic form 101 needs a system approved by the Tax Authority. So the app prepares the hours, shows samples and tracks forms, and leaves the calculation to the accountant.
6. **Permissions enforced in the database.** An employee can't read anyone else's wage data or payslips, even by going around the screen. Only the manager can write to the schedule: a lead's change is saved in the lead's own area, and the app applies it only if that person leads that exact shift.

## How I worked

- I wrote a requirements document and built the system in rounds with Claude: I defined what was needed, tested each version and fixed what didn't work.
- I added features as needs came up: the shift lead role, tasks, team announcements, the cost dashboard, and later task reminders, exports, lead-managed swaps, documents, the floor map and reservations.
- Claude wrote the code. I defined the product, made the decisions and checked the result.

## Connection to ERP work

The same skills I use on SAP projects went into this one: mapping a business process, defining roles and authorizations, deciding which numbers a manager needs (labor cost against revenue), and testing each round against the requirements.

## Result

A working system tested with eight months of demo data: 14 employees, 36 weeks of schedules and about 140 shift reports. In the demo, labor cost comes to about 23% of revenue on the shifts that have a report. The data is made up, and the system hasn't been used in a real cafe yet.

## Known limits

- Reminders appear inside the app. It can't send push notifications to a phone.
- The weekly hour limit is a number the manager sets. The system doesn't check labor law, such as overtime or rest between shifts.
- The floor map has a fixed set of six areas in a made-up layout. Tables can be moved, but the areas can only be renamed.
- Reservations are typed in by the staff. There is no online booking for guests.
- Payslips are samples with made-up deduction rates, and are marked that way. The app should not hold real payslips, ID numbers or bank details.

## About the code

[index.html](index.html) is the whole app: one page built with Preact and htm. It runs as a Claude artifact and uses Claude's built-in database and sign-in, so opening the file on its own shows a message that those services are missing. Excel and Word exports load the ExcelJS and docx libraries when they are needed. The demo data lives in that database, not in this file.
