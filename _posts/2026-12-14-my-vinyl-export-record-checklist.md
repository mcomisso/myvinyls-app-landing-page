---
layout: post
title: "How to export a record checklist from My Vinyl on Android"
description: "Export a focused record checklist from My Vinyl on Android. Choose folders and fields, keep wanted records separate, and save a readable PDF or spreadsheet."
date: 2026-12-14 05:31:01 +0000
category: app-tips
tags: [my-vinyl, collection-export, record-checklist, folder-filtering, collection-management, app-guide]
author: Matteo Comisso
reading_time: 6
image: /assets/blog/images/2026-12-14-my-vinyl-export-record-checklist.webp
image_alt: "Worn kraft record jackets stand in a wooden crate on a scratched table beside a closed silver laptop, a face-down phone, and blank paper with a pencil."
---

A list of every record associated with my account is not necessarily the list I need beside a shelf. Wanted records don't belong in a count of what I own. Personal notes and a dozen extra columns can make a simple check harder to read.

My Vinyl's Android export lets me choose the source lists, collection folders, and fields before creating a file. I would start with one folder and a few identifying columns. The useful result is a checklist I can compare with physical copies, not the largest file the app can produce.

## Decide what the checklist needs to answer

For a shelf check, my question would be whether the copies assigned to one folder are actually there. For a list to share, it might be which titles and editions someone needs to recognize. Those tasks call for different columns, even when they use the same records.

This walkthrough follows the current Android implementation and its English controls. The Android release history documents spreadsheet and PDF exports, followed by additions including conditions, catalog numbers, and custom fields.[1] It does not establish that the iOS route is identical. Export requires Platinum access in the current Android code, so the app may show its upgrade screen before opening the options.

A selected-field export is also separate from the screen's Backup actions. Here, the goal is a readable report, not a restore file. Leave those actions alone while making this checklist.

## Choose Collection and select actual folders

Open Settings, choose Storage, then Export Collection. If you aren't signed in, that entry first takes you to sign-in. The export screen has separate Collection and Wantlist switches under Source, so check them before choosing the file format.

For the first attempt, use a folder whose contents you can inspect without moving a roomful of records. The Journal's [guide to creating folders and moving records](/blog/2026/11/my-vinyl-manage-folders/) covers assigning copies to those ordinary folders. Export reads those assignments; it doesn't work out which shelf a record physically occupies.

1. Open Export Collection and leave Collection on under Source.
2. Turn Wantlist off for a list of owned copies only. These switches are independent, so enabling Collection does not automatically exclude Wantlist.
3. Turn on Filter by folder, then open Choose folders.
4. Select the folder you intend to check. Confirm that the screen reports a selected folder rather than leaving the choice empty.
5. Open Choose fields before creating the file. Set the columns for this particular task rather than accepting every default.

The empty-folder choice has an important meaning. With Filter by folder on but no folders selected, the current implementation exports every collection folder. It does not produce an empty checklist. Select an actual folder if you want a subset.

Folder filtering only narrows Collection. If Wantlist remains on, its entries still join the export. For a combined report, include the Source field so each row identifies which list supplied it.

## Keep the columns useful and the notes private

For a first shelf check, I would use Title, Artist, Catalog number, and Folder. That gives me something to identify the edition and somewhere to check its assignment. Add Format if the folder contains several physical formats or similarly titled editions.

Choose fields has Deselect all, Select all, and Defaults controls. Deselect all is a useful starting point for a short report, provided you then select the fields you need. The app requires at least one selected field and matching records before it can export.

The picker also offers separate Media condition and Sleeve condition fields. These carry stored grades; the export doesn't inspect a disc or infer a sleeve's condition. A blank grade is a prompt to check the copy, not evidence that it is Mint.

Each collection copy becomes its own row. Two copies of the same release can therefore look like duplicates when you export only Title and Artist. Include Folder or the separate condition fields when they help you distinguish copies, and don't delete a collection entry just because a title repeats in the file.

Before sharing, consider whether Notes or Personal note belongs in the report. I would omit private buying comments from a simple shelf checklist. Choosing fewer fields at the start is easier to review than remembering to remove them from a file afterward.

## Choose PDF for reading or a spreadsheet for sorting

The format selector offers CSV, Excel, PDF, and JSON. I would choose Excel for a list I plan to sort and annotate in a spreadsheet. JSON is for structured data work, not the first choice for a paper checklist.

CSV is useful when another program needs a plain-text table. RFC 4180 documents its comma-separated fields and the quoting needed when values contain commas, quotation marks, or line breaks.[2] Don't split a CSV line at every comma by hand. An album title containing a comma can still belong in one field.

PDF suits a list you want to read or print as pages. The Library of Congress describes PDF as a format for formatted, page-oriented documents.[3] That explains the practical choice here, but it doesn't mean a PDF is the best source for later spreadsheet analysis.

My Vinyl's current Android PDF writer uses landscape A4 pages and groups the selected columns in sets of up to five. Each group repeats the rows. A wide export can therefore repeat the same records on later pages with different columns; that is not evidence of extra collection copies.

For a paper check, I would keep the first export to five columns or fewer. If I need more information later, I can make another report rather than carry several column groups through the shelves.

## Save the file and inspect the saved copy

Tap Export PDF, Export Excel, or the corresponding button for your chosen format. When the app shows Export ready, it offers Share and Save to device. Creating the file and saving a copy to a location you chose are separate steps.

Save to device opens Android's system file picker. Android documents this as a way for the user to choose where a new file goes, including locations supplied by document providers.[4] Don't assume the export has already appeared in Downloads. Complete the picker and check the saved file.

1. Save the export somewhere you can find again, then open that copy outside My Vinyl.
2. Confirm that it contains the intended folder and excludes wanted records if this is an owned-copy check.
3. Find a familiar title and inspect its catalog number and folder. Check a repeated title against the actual copies before treating it as an error.
4. Review the selected columns for private information before using Share or forwarding the saved file.

CSV and Excel use stable English column headers in the current implementation. The PDF uses translated labels. A header language difference does not by itself mean you selected the wrong fields.

## Check one folder before widening the report

The export reads collection and wantlist information stored on the device. If a recent addition is missing, check that it has reached the app before treating the file as a complete inventory. A report can only show the information available when you create it.

I would compare the small export with the chosen folder's physical copies, then investigate discrepancies in the app. An unexpected row might be a wrong folder assignment. A missing row might be an entry that hasn't arrived on the device. Neither proves that a record has gone missing from the house.

Start with one folder, choose the identifying fields, and save a file you can open. Put that checklist beside the records and check the first copy. Expand the report after you know it answers the question you started with.

## Sources

[1] [My Vinyl+: Android release history, export formats and field additions](https://myvinyls.app/changelog/android/)

[2] [RFC Editor: RFC 4180, Common Format and MIME Type for Comma-Separated Values Files, October 2005](https://www.rfc-editor.org/rfc/rfc4180)

[3] [Library of Congress: PDF, Portable Document Format Family](https://www.loc.gov/preservation/digital/formats/fdd/fdd000030.shtml)

[4] [Android Developers: Access documents and other files from shared storage](https://developer.android.com/training/data-storage/shared/documents-files)
