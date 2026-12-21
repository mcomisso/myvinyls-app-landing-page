---
layout: post
title: "How to save copy-specific notes in My Vinyl on Android"
description: "Save notes for individual record copies in My Vinyl on Android. Choose the right copy, describe what you observed, and check that your changes reached it."
date: 2026-12-21 05:30:20 +0000
category: app-tips
tags: [my-vinyl, copy-notes, record-documentation, collection-management, listening-notes, app-guide]
author: Matteo Comisso
reading_time: 6
image: /assets/blog/images/2026-12-21-my-vinyl-copy-notes.webp
image_alt: "A black LP with a blank cream label rests on a paper sleeve beside an open blank notebook, a pencil, and a face-down phone on a worn wooden table."
---

"Slight noise" is the kind of note I wouldn't want to find six months after buying a record. Which side was noisy? Did I play it, or only look at it? If I own two copies, which one did I mean?

My Vinyl's Android record page has a My notes card for the selected collection copy. I would use it for observations I can't recover from the album title or a condition grade. A useful first note might identify an included insert, a sleeve defect, or a passage I actually checked, without turning a guess into a fact.

## Choose the physical copy before writing

This guide follows the current Android implementation and its English controls. The Android release history records the addition of editable copy notes and separate pages for individual collection copies in version 1.4.1.[1] It doesn't establish that the iOS controls follow the same route.

Open the record from your Library and find My notes below the copy's condition information. This card belongs to a copy in your collection. A search result for a record you don't own isn't the same starting point.

When you own several copies of the same release, the page offers a selector labeled with a position such as Copy 1 of 2 and the folder name. Its menu includes the copies' folder, added date when available, and stored grades. Select the copy that matches the record beside you before opening the notes editor.

The selector does not identify a physical disc by looking at it. If both copies share a folder and grades, inspect their existing notes and distinguishing details first. I would not write a playback observation until I could connect the selected entry to the copy I played.

## Describe what you observed, not what you assume

I would start with a date and a statement that another person could check. For example, a hypothetical entry could read, "December 21, 2026. Original lyric insert present. Sleeve has a short split at the top edge. Side B not play-checked." That last sentence prevents an incomplete inspection from becoming an implied promise.

NEDCC's guidance for larger audio-preservation projects asks for item-level inventory information, including visible condition. Its specialists describe condition after visual examination.[2] A home collection doesn't need the same paperwork, but that distinction is useful. A visible mark and an audible problem are different observations.

If you listened, name the side and track. "Three clicks near the start of B2 on today's play" is more useful than "bad pressing." The second phrase claims a cause you may not have established. A note should preserve the observation even when you don't yet know the explanation.

Don't play a suspect record merely to complete the field. The Canadian Conservation Institute warns that degraded media may suffer more damage during use and that some should not be played before remedial treatment.[3] For a damaged or contaminated disc, recording what you can see and leaving playback unchecked can be the appropriate result.

## Add a note and save the text you intend to keep

My notes offers Add a note when it is empty and Edit when it already contains text. These open a sheet with the existing note, a text field, Cancel, and Save. In the current Android implementation, editing this synced copy-note field does not require Platinum.

1. Confirm the selected collection copy, then tap Add a note or Edit in My notes.
2. Read the existing text before changing it. Keep earlier observations that still explain the copy's history.
3. Add the dated observation. Separate an inspection you completed from a check you still intend to make.
4. Tap Save to submit the text, or Cancel to leave the stored note unchanged.
5. Read the card after the editor closes. Check both the wording and the copy it belongs to.

![An example copy note about a record-fair purchase and an included insert, with the Edit button beneath it.](/assets/blog/images/2026-12-21-my-vinyl-copy-note-example.webp)

*This crop of a rendered Android Compose test screen shows example note text and the Edit control, not a live account.*

The editor saves the text field as a whole. It doesn't add a dated entry automatically or preserve a separate revision history. To clear the copy note, remove its text and choose Save. Use Cancel if you only wanted to inspect what was there.

## Check the result and handle a failed save

The card shows your new text immediately while the save request runs. That immediate change is not, by itself, proof that the synced save succeeded. Keep the page on the intended copy while you check the result.

If the request fails, the app can restore the earlier note and show a failure message. When that message offers Retry, the action resubmits the attempted text. Other rejected collection changes can produce a different message, so don't assume every failure has the same recovery button.

I would stop editing, check the message, and use Retry if it is available. Afterward, revisit the same copy and read its note. For a long observation I couldn't easily reconstruct, I would keep a temporary text copy until I had confirmed the save.

Changing a note does not change the media or sleeve grade. If the observation calls for a grading update, that is a separate action. The Journal's [guide to saving record and sleeve conditions](/blog/2026/11/my-vinyl-record-sleeve-conditions/) covers those controls without treating the two grades as interchangeable.

## Keep My notes separate from Personal notes

Some Android record pages also show a Personal notes card farther down. It is a different field, not another view of My notes. The implementation keeps Personal notes on the device under the release identifier, while My notes belongs to the selected collection copy and follows the synced collection-note route.

That distinction matters when you own two copies. A release-level personal note is not the place to assume that a scratch description will follow only one physical copy. Use the selected copy's My notes card for that observation.

The separate Personal notes card also depends on whether that feature is enabled in the app's configuration. Don't spend time hunting for it if it isn't on your page. You do not need it to complete this copy-note procedure.

Neither field's name is a reason to store sensitive information. I would leave payment details, addresses, and anything I wouldn't want included in a later report out of a record note.

## Leave one note you can use next time

A short update is easier to check than a paragraph that repeats the album's public history. Keep the copy's distinguishing information, then add a date when a new inspection changes what you know. If an earlier problem no longer occurs, record the later result rather than silently rewriting the old observation.

CCI identifies the loss of associated information as a collection risk.[3] My practical response would be modest. Keep the observation attached to the right entry, and make it specific enough to reconnect with the physical copy later.

Choose one record now, confirm its copy, and replace an ambiguous note with something you actually observed. If you haven't played side B, say so. The next time you open the page, you should know what you checked and what remains to do.

## Sources

[1] [My Vinyl+: Android release history, version 1.4.1 copy notes and individual-copy pages, checked December 21, 2026](https://myvinyls.app/changelog/android/)

[2] [Northeast Document Conservation Center: Working with audio preservation, condition descriptions and item-level inventories, checked December 21, 2026](https://www.nedcc.org/working-with-nedcc/audio-preservation)

[3] [Canadian Conservation Institute: Joe Iraci, Caring for audio, video and data recording media, 2020, physical damage and loss of associated information](https://www.canada.ca/en/conservation-institute/services/preventive-conservation/guidelines-collections/caring-audio-video-data-recording-media.html)
