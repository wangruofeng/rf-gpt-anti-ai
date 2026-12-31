# UI review cases

[简体中文](cases.md) · **English**

Each diagram compares the original interaction on the left with a proposed fix on the right. The measurements belong to the examples. When reviewing another product, check its design system and measure the rendered interface.

## 01 · DO case · Give the dropdown arrow room

![Case 01. Before — Arrow touches edge. After — Room for the arrow.](images/01.svg)

**Context.** A single-select field shows a chevron on the right. In a screenshot of the developer filter, the selected value was “OpenAI · 2” and the arrow touched the border.

**Fix.** Leave space between the visible arrow and the inside edge of the border. The example uses **8 px**. Adjust the icon slot or end padding first. If the arrow is absolutely positioned, adjust its offset and reserve enough room for it beside the text.

**Verify.** Measure the rendered gap from the arrow’s visible edge, especially when the icon is rotated. Check vertical alignment. Try a long label at a narrow width and confirm that the text clears the icon.

## 02 · Base case · Keep arrows that convey direction or state

![Case 02. Before — Every link has an arrow. After — Keep the disclosure arrow.](images/02.svg)

**Context.** Home links, back links, contents lists, and external references all used arrows.

**Observed.** “Read the 2025 Berkshire shareholder letter” already described the action. Each year had an outbound arrow even though it opened an internal page. The back arrow next to “All series” repeated the label.

**Fix.** Ask what the reader would lose if the arrow disappeared. Use link styling and visible focus for clear destinations. Label adjacent years explicitly, such as “Previous year · 2024”. Keep the chevron on a selector and the disclosure indicator on an expandable section.

**Verify.** Open a letter, return to the index, and visit adjacent years on desktop and at a narrow width. Look for empty icon columns and missing focus indicators. Check that disclosure arrows follow the open and closed states.

## 03 · Base case · Use dividers to group or align information

![Case 03. Before — Lines on every row. After — One line per group.](images/03.svg)

**Context.** Indexes, sidebars, and articles often accumulate a rule under every heading and row.

**Observed.** In the shareholder letter archive, lines appeared below the index heading, above each section, near pagination, and in the footer. Type size, alignment, and spacing already identified these groups.

**Fix.** Remove one rule at a time and check the hierarchy. A line below column headings can help. Fine row rules can help readers follow a financial figure across a wide table. Evaluate sticky headers, quotation marks, control outlines, and keyboard focus separately.

**Verify.** Scroll through the home page, index, and article at desktop and narrow widths. Check the end of the text and the next action. Trace one row from its label to the last amount. Check quotations and keyboard focus again.

## 04 · DO case · Keep the entire search focus ring visible

![Case 04. Before — Clipped focus ring. After — Full focus ring.](images/04.svg)

**Context.** A search field sits above a scrolling list in a dropdown.

**Observed.** In a provider filter screenshot, the lower edge of the focus ring appeared cut off where the field met the results.

**Fix.** Put the icon and input inside one wrapper. Draw the ring on the wrapper using `:focus-within`, leave clearance around it, and limit scrolling to the results list. Preserve the keyboard focus indicator.

**Verify.** Focus with both mouse and keyboard. Type a long query, scroll through the results, then clear the field. Check all four edges and corners. The caret should clear the icon and the input should stay visible.

## 05 · Base case · Share the control behind single and multiple selection

![Case 05. Before — Same UI, mixed controls. After — One shared control.](images/05.svg)

**Context.** Filters, sorting, pagination, currencies, and dynamically generated options appear in the same product.

**Observed.** The model catalog handled opening and closing separately for single selection, multiple selection, and the API page. Similar triggers had different arrows, selection marks, and keyboard behavior.

**Fix.** Inventory static, dynamic, and mobile entry points. Reuse an existing component or centralize the trigger, overlay, options, focus, and dismissal logic. Close after single selection. Keep a multi-select open for further choices. Provide extension points for search and favorites.

**Verify.** Check the shared implementation in code. Move with arrow keys, confirm with Enter, and toggle with Space where appropriate. Compare selections, summary, and results after changing languages, clearing filters, and restoring saved values.

## 06 · DO case · Keep lists steady and close one overlay at a time

![Case 06. Before — Esc closes both layers. After — Esc closes inner menu.](images/06.svg)

**Context.** A long multi-select list or a dropdown inside a filter panel.

**Observed.** Rapidly selecting API providers in the model catalog scrolled the first item out of view. On narrow screens a parent panel can also clip a nested menu.

**Fix.** Update only what changed. Preserve the active option, keyboard focus, and scroll position. Keep targets still during animation. Choose the opening direction and maximum height from the available space. Use a top-level overlay when needed. Let the innermost layer handle dismissal first and return focus to its trigger.

**Verify.** Select two items halfway down the list. Open a submenu near a screen edge and reach both ends. Press Escape once to close the submenu, then again to close the parent. Check that the page and selected values are unchanged.

## 07 · DO case · Share one SVG checkmark across success and selection states

![Case 07. Before — Mixed checkmarks. After — One SVG checkmark.](images/07.svg)

**Context.** Checkboxes, selected options, comparison buttons, and copy confirmations all show a checkmark.

**Observed.** The model comparison button used a font glyph while the copy confirmation used a separate icon path. At small sizes their strokes and baselines differed.

**Fix.** Reuse one SVG or icon component for custom checks. Match stroke width, caps, and alignment. Avoid font-dependent glyphs and emoji. Hide decorative marks from assistive technology and expose state through native controls or the appropriate accessibility attributes.

**Verify.** Compare the marks at actual size on light, dark, and selected backgrounds. Check contrast and centering. Toggle with the keyboard and verify that assistive technology reports the visible state.

## 08 · Base case · Prevent accidental selection while keeping content copyable

![Case 08. Before — Labels get selected. After — Content stays selectable.](images/08.svg)

**Context.** Buttons, tabs, menu options, and interactive tables with row selection or horizontal dragging.

**Observed.** Dragging across controls in the model catalog could highlight labels and cell text.

**Fix.** Scope `user-select: none` to controls and drag surfaces that need it. Keep inputs, editors, code, addresses, and useful table values selectable. When a copy button fails, people should still be able to copy the value by hand.

**Verify.** Drag across labels, tabs, and interactive rows. Check that clicking and keyboard focus still work. Select a search term, an address, and some code. Simulate a failed clipboard write and copy the text manually.

## 09 · Base case · Make the icon and label describe the next action

![Case 09. Before — Ambiguous action. After — Action and state agree.](images/09.svg)

**Context.** One feature appears in the sidebar, a primary button, and a results page. Its state changes during use.

**Observed.** Two rectangles in the model catalog looked like a split-view switch. The intended action was a head-to-head comparison.

**Fix.** Write down what clicking will do. Choose a distinct icon for that action. The catalog paired crossed swords with “模型 PK” (compare models), a close icon with “退出 PK” (exit comparison), and “开始 PK” (start comparison) once the choices were ready. Adapt the wording and metaphor to your audience.

**Verify.** Compare labels and icons across all entry points. Enter the mode, select models, confirm, and exit. Each label should describe the next step. Give icon-only buttons accessible names.

## 10 · Base case · Reuse primary navigation on subpages

![Case 10. Before — New logo, repeated links. After — One navigation system.](images/10.svg)

**Context.** A workspace contains peer pages, feature-specific navigation, and footer links.

**Observed.** The rankings page used a different brand icon from the home page. Footer links repeated existing destinations and the sidebar duplicated a shortcut hint already present in the search field.

**Fix.** Share the primary navigation, brand assets, and active-page state. Keep the sidebar and breadcrumb structure consistent. Consolidate duplicate links while preserving necessary mobile alternatives. Keep the shortcut working when removing redundant hints.

**Verify.** Visit the page from home and via a direct link. Check the brand, active item, breadcrumb, and heading. Collapse the sidebar or narrow the viewport. Verify access to primary actions, search, and shortcuts.

## 11 · Base case · Give a feature page character within the site theme

![Case 11. Before — Competing accent colors. After — Shared palette.](images/11.svg)

**Context.** Rankings, featured pages, and dashboards have their own hero areas, cards, and charts.

**Observed.** The SOTA leaderboard used a different accent palette. The eyebrow “Frontier models” repeated the title.

**Fix.** Reuse the site's accent, surface, border, and text tokens. Let composition and data graphics distinguish the page. Keep an eyebrow when it adds scope, date, or status. Close the extra gap after removing redundant text.

**Verify.** Switch between home and the feature page in light and dark modes. Check navigation, selection, buttons, focus, and chart contrast. Change languages and shrink the window. Look for blank lines and clipped headings.

## 12 · Bad case · Adjacent dropdown options touch

![Case 12. Before — Adjacent options touch. After — 5 px between options.](images/12.svg)

**Context.** Whole rows are clickable. Hover, keyboard focus, and selection each apply a background.

**Observed.** In AI News, rows had generous internal padding, but two highlighted options still shared an edge.

**Fix.** Add `row-gap` to the shared list or use a start margin between siblings. Preserve row height and avoid extra space at the ends. AI News used 5 px. Choose a gap that suits the density of your menu.

**Verify.** On desktop and mobile, move focus or the pointer next to a selected option. Test scrolling, keyboard navigation, selection, and dismissal. At viewport widths of 1440 px and 390 px, the measured gap was 5 px in the RSS category, source, and date filters and the X account and date filters.

## 13 · Bad case · Backgrounds of independent controls merge

![Case 13. Before — Highlights merge. After — Leave gaps between controls.](images/13.svg)

**Context.** Rows and side-by-side buttons can show background colors at rest, on selection, on hover, and on keyboard focus. See case 12 for menus.

**Observed.** On the 云尺 dashboard, hovering next to a selected ranking row joined the highlights. During a quick pointer sweep, a fading background could also touch the next one.

**Fix.** Set a stable `gap` or margin between independent controls. Keep the hit areas intact. Padding alone extends the background. The dashboard used 6 px between ranking rows and 4 px between narrow-screen refresh buttons. Keep continuous indicators such as a single progress bar intact.

**Verify.** Select an item, hover or focus the next one, then sweep across the group. Check for a visible strip of the container background throughout the transition. Verify the first and last edges, layout stability, and narrow-screen overrides.

## 14 · Good case · Show loading placeholders only while waiting

![Case 14. Before — Cached image flashes. After — Cached image stays visible.](images/14.svg)

**Context.** On the long-form reading site, readers open an author index, navigate to an article, load more text, then open an image viewer.

**Observed.** A loading message gave little sense of the layout. Pictures appeared abruptly. Adding a fade sometimes made things worse. When an already visible image received a load event, its opacity went back to zero and it flashed.

**Fix.** Match placeholders to the final layout. Use cover and title shapes for the index and varied line lengths for text. When appending content, leave the existing text in place. Fade in new avatars and covers. In the viewer, the old image faded out over 180 ms and the new one faded in over 260 ms. Adjust timing to fit the product.

**Wait before showing a skeleton.** Send the request immediately. Keep useful static content visible. For navigation, article loading, filtering, and translation switches, the reading site used a 120 ms threshold. Skip placeholders on cache hits or fast responses. Replace them as soon as data arrives, even mid-animation. Cancel stale timers when the destination changes.

**Keep the waiting state quiet.** Remove the permanent initial skeleton and the fallback link that used to appear after 850 ms. Keep an accessible status announcement. Show recovery actions when a request actually fails.

**Verify navigation.** Test cached, fast, slow, and consecutive visits. Count flashes throughout the transition. In Chrome, delaying the author index by 1,350 ms produced one skeleton and no extra hint after 850 ms. A cached revisit showed none. Check the final article body so retained text from the previous page cannot give a false pass.

**Handle inline images separately.** If `complete && naturalWidth > 0`, leave the image visible. Otherwise keep a placeholder behind it. After `decode()`, confirm that `currentSrc` still points to the same resource. Fade in the image as its placeholder fades away. The site used 220 ms. Exclude inline images from global entrance animations. Offer the original link if loading fails.

**Verify transitions.** Try slow requests, cached images, rapid switches, and immediate reopening. Check retries and stale frames. With reduced motion, keep skeletons still and show images directly. Chrome navigation and pagination checks passed on a slow connection. Simulated images covered switching and reduced motion.

**Check individual frames.** Sample computed `opacity` with `requestAnimationFrame`. A visible image should stay visible. A pending image should approach 1 without dropping back. A 1 → 0 → 1 sequence suggests a second animation. In the original Chrome tests, both fast and delayed images stayed visible after appearing. Reduced motion switched from 0 to 1 directly. A simulated failure exposed the original link.

## 15 · Good case · Separate active and hovered outline entries

![Case 15. Before — 0 px between rows. After — 6 px between rows.](images/15.svg)

**Context.** The article outline in 拾页 highlights the current section. Pointing to the next one should make it clear where a click will take you.

**Observed.** Adjacent buttons touched, merging the two backgrounds. Extra padding enlarged the backgrounds and left the problem in place. See case 13.

**Fix.** The outline used `#readingOutline button + button { margin-block-start: 6px; }`. This keeps the clickable area and indentation while adding space only between siblings. For other groups, use a stable gap along the layout axis. Adjust the value for the density of the interface.

**Verify.** Select a middle entry. Hover and focus the neighbors in turn, then move quickly across them. The container background should remain visible between rows. Check wrapped titles, nested levels, and both ends of the list at desktop and mobile widths. States should change without layout shifts.
