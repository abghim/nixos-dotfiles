---
name: stuco-html-email
description: Build or update dated Newton Student Council HTML emails from Markdown files such as oct27.md. Use when asked to build, format, or convert a dated STUCO Markdown announcement into an HTML email.
---

# Student Council HTML Email

Turn a dated Newton Student Council Markdown announcement into a polished, Gmail-friendly HTML email that follows the established files in the current directory.

## File Rules

1. Read the requested Markdown source completely before editing.
2. Derive the output filename from the source stem. For example, `oct27.md` must produce `oct27.html`.
3. Never write a dated announcement into `mail.html` or another dated file unless the user explicitly requests that exact destination.
4. Do not overwrite unrelated dated emails. Treat each date as a separate message.
5. Use the nearest existing dated HTML email as the visual reference. Fall back to `mail.html` only when no dated HTML template exists.
6. Re-read the Markdown immediately before editing when the user says its content changed.

## Visual System

Preserve these established defaults unless the user requests otherwise:

- White background with a centered, restrained email layout.
- Outer email width of `560px`, fluid at smaller viewport sizes.
- Inline styles for important presentation because email clients strip or limit embedded CSS.
- Gowun Batang requested through Google Fonts, with `Georgia, serif` as the required fallback. Do not claim that Gmail will reliably render the web font.
- Centered `h1` reading `Newton Student Council`.
- A single non-wrapping member line:
  `Leo Kim (President) &middot; Aiden Ghim (Vice President) &middot; Yubin Han (Secretary)`
- Centered date below the member line, derived from the source filename or explicitly supplied content.
- One clean gray divider below the header.
- Readable body typography around `17px` with generous line height.
- Simple typographic signature, not a card or bordered box.
- Coral `#ed6257` only for purposeful emphasis and CTA buttons.
- Rounded CTA buttons with white text when the Markdown contains a primary link.

Avoid decorative cards, gradients, shadows, oversized accents, and generic marketing-email styling.

## Content Formatting

- Preserve the source's meaning, ordering, emphasis, links, names, and titles.
- Do not invent facts, URLs, translations, dates, or event details.
- Do not silently restore text that was removed from the Markdown.
- Convert paragraphs to spaced `<p>` elements.
- Convert Markdown emphasis to `<strong>` or `<em>` with email-safe inline styles.
- Format ordinary bullet lists as semantic `<ul>` and `<li>` elements with inline margins and padding.
- For schedules containing explicit times, group activities under their corresponding time headings while preserving every listed activity and its order.
- Keep Korean text as Unicode and add `lang="ko"` to the closest useful container.
- Keep the signature in this structure unless the source says otherwise:
  `Sincerely,` followed by the name, title, and organization on separate lines.

## Email Compatibility

- Use presentation tables for the outer shell, centered buttons, and multi-column image layouts.
- Keep critical styling inline.
- Include `meta charset`, viewport, and `x-apple-disable-message-reformatting` metadata.
- Include a short hidden preheader that accurately summarizes the message.
- Use both HTML attributes and inline CSS where older email clients benefit, such as table widths, alignment, and button background colors.
- Expect HTML validators to warn about legacy table attributes used for email compatibility. Treat warnings as acceptable, but fix structural errors.
- Do not use JavaScript, forms, video, complex selectors, CSS Grid, or flexbox.

## Images

Only include images when the user explicitly asks for them.

When HEIF images must be converted, use ImageMagick and retain the originals. For photographic email assets, prefer optimized JPEG output:

```sh
magick "input.heif[0]" -auto-orient -resize "720x480^" -gravity center -extent 720x480 -strip -colorspace sRGB -quality 82 "output.jpg"
```

For five images, use a table-based three-over-two layout with equal aspect ratios and consistent total row width.

Local paths such as `assets/photo.jpg` are suitable for local previews only. They break when a rendered local HTML file is copied into Gmail because Gmail does not upload the referenced files. Before preparing a sendable message with images, establish one of these delivery methods:

1. Public HTTPS image URLs.
2. Gmail/Apps Script CID inline images.
3. Manual image insertion in the Gmail composer.

Never imply that relative local image paths will survive Gmail copy and paste. If no delivery method is specified, ask one short question before adding images.

## Workflow

1. Read the requested Markdown and identify its date, sections, links, signature, languages, and media placeholders.
2. Inspect the nearest dated HTML email for the current layout and typography.
3. Create or update only the matching dated HTML file.
4. Format the source into the existing visual system with the smallest necessary changes.
5. Search the finished file for stale dates, old preheader copy, placeholders, omitted source sections, and references copied from another announcement.
6. Validate with `tidy -errors -quiet <dated-file>.html` when available.
7. Report the output filename and any material email-client limitation, especially web fonts or image delivery.

## Completion Checklist

- Output filename matches the Markdown stem.
- Header date matches the announcement date.
- Member line remains on one line.
- Every source section appears exactly once.
- Removed source text does not remain in the HTML.
- Links point to the supplied destinations.
- Signature matches the source.
- No unrelated HTML file was changed.
- No unresolved placeholder remains.
- HTML has no structural validation errors.
