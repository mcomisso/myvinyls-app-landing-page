---
layout: post
title: "How to browse genres and decades in My Vinyl's Smart Folders"
description: "Use My Vinyl's Smart Folders on Android to browse your collection by genre or decade, understand overlapping counts, and check why a record is missing."
date: 2026-11-30 05:30:10 +0000
category: app-tips
tags: [my-vinyl, smart-folders, genre-browsing, release-decades, collection-management, app-guide]
author: Matteo Comisso
reading_time: 6
image: /assets/blog/images/2026-11-30-my-vinyl-smart-folders.webp
image_alt: "Record jackets and two blank dividers stand in a wooden crate on a worn table beside a black phone lying face down."
---

Sometimes I know the kind of record I want to play before I remember a title. Smart Folders in My Vinyl let me browse the collection by genre or decade without moving copies out of their ordinary folders. The useful question is what those groups actually contain.

A genre group can include a record that appears elsewhere too. A decade group follows the year stored for the release, which is not necessarily the year the music was recorded. Understanding those two limits makes the menu more useful than treating it as a definitive map of musical history.

This guide follows the current Android code and its English labels, not an assumption that the iOS controls match. My Vinyl publishes a separate Android release history.[1] If these options are absent from your installed version, check for an update first. The walkthrough does not establish that every distributed version already includes them.

## Browse across folders without moving records

An ordinary folder and a Smart Folder do different jobs. An ordinary folder holds the collection copies assigned to it. A Smart Folder selects matching copies across the collection, regardless of their ordinary folder. Choosing Jazz does not transfer a record into a new storage location.

That distinction matters if you already use folders to describe shelves or rooms. You can leave that filing system intact and browse by genre when choosing music. Return to the ordinary folder when you want its assigned contents again.

The Journal's [guide to creating folders and moving records](/blog/2026/11/my-vinyl-manage-folders/) covers that separate workflow. I would use ordinary folders for where copies belong, then Smart Folders for an automatic view of the information already attached to them. You do not need to create a folder named after every genre.

## Enable the groups and choose one

The Android settings screen has a Library section with two switches, Smart folders: Genres and Smart folders: Decades. Both default to on in the current implementation. You can hide either set without removing the collection entries used to build it.

For a first attempt, choose a genre you expect to recognize. This gives you a few known records to check before making assumptions about the rest of the collection.

1. Open Settings and find Library. Turn on Smart folders: Genres, Smart folders: Decades, or both.
2. Return to Library and open the folder selector above the records. It shows All when that destination is active, or the name of the current destination.
3. Find the Genres or Decades section in the menu. The app lists groups supported by the collection's stored information, rather than an empty entry for every possible genre or decade.
4. Select one group. Genre names appear alphabetically, while decades run newest first.
5. Clear any collection search or format filter for the first check. Look for a record you expected to see.
6. Open the folder selector and choose All to return to the collection-wide view.

A genre and a decade are separate destinations in this menu. Choosing a decade replaces the genre destination. It does not create a combined selection such as Jazz from the 1970s. The collection search and format controls provide further narrowing within the selected group.

## Read genre counts as overlapping groups

Smart Folders use the genres stored in each collection entry's release information. A copy with more than one genre can appear in more than one group. Repeated instances of the same genre within that entry do not make it count twice within that group.

For a hypothetical example, one copy carrying both Rock and Funk contributes to each corresponding group. Adding those genre counts together would count the same copy more than once. Two collection copies of a release can also contribute separately, so these are not counts of unique album titles.

Genre information is a browsing aid, not a complete description of what you will hear. The Library of Congress's music vocabulary project separates genre and form from medium of performance, such as the instruments or voices involved.[2] My Vinyl does not claim to use that library vocabulary. The distinction is useful here because a genre label alone cannot answer every listening question.

I would open a broad group, inspect the titles, and choose something familiar before judging whether the grouping suits tonight's listening. If a record lacks usable genre information, it will not acquire a genre membership just because its artist seems an obvious fit. Start from All when looking for an unexpected omission.

## Check which year puts a record in a decade

The decade calculation uses the year stored in the collection entry's basic release information. A year of 1977 belongs in the 1970s. An unknown year represented as zero does not produce a decade group, though the copy remains available through All.

This is not an automatic original-recording-date lookup. Suppose, as a hypothetical example, an album first issued in 1977 has a later edition whose stored year is 2024. That entry belongs in the 2020s under this rule. Its placement does not say the musicians recorded the album then.

Library cataloging standards make the underlying distinction explicit. The Library of Congress's MARC 21 date guidance distinguishes a reissue date from an original date, and a release date from a production or recording-session date.[3] One year cannot silently stand for all of those events.

Before using a decade group as a historical listening program, inspect the release year for the records you choose. I would not change a correct edition year just to make a favorite album appear in the decade I associate with it. Browse by title when the musical period and the edition's stored date differ.

## Check filters before assuming a copy disappeared

The folder menu's group counts come from the whole collection before the browsing search and format filters apply. The visible list then combines the selected Smart Folder with those filters. A menu count and a shorter results list can therefore both be correct.

If Jazz shows more copies in the menu than you can see, clear the collection search first. Then check the format selection. A collection that includes CDs as well as vinyl can have matching copies that the current format filter hides.

Settings can change the destination too. If you turn off the group type you are browsing, the current implementation returns the destination to All. It also falls back to All if the selected group no longer exists in the collection. Neither action deletes records, and any remaining search or format filter still deserves checking.

Custom order is not available for Smart Folders in the current Android implementation. These groups are automatic browsing views, not manually arranged folders. Return to All or an ordinary folder for the separate arrangement controls.

## Choose one record, not a new filing project

There is no need to rebuild your shelves around an automatic menu. I would keep location folders for finding physical copies and use a genre or decade group when the problem is choosing what to hear. Check the stored information when a result surprises you, rather than moving records to correct a browsing view.

Open one genre now, clear the extra filters, and pick a record you have not played recently. If you choose by decade instead, check its release year before treating it as a period selection. The next step is to retrieve that copy and play it, with your existing filing system still intact.

## Sources

[1] [My Vinyl+: Android release history](https://myvinyls.app/changelog/android/)

[2] [Library of Congress: Genre/Form Terms for Musical Works and Medium of Performance Thesaurus](https://www.loc.gov/catdir/cpso/genremusic.html)

[3] [Library of Congress: MARC 21 field 008, date types and publication status, May 2026](https://www.loc.gov/marc/bibliographic/bd008a.html)
