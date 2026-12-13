## What it does

Adds 11 codes, `organ0001.00146`–`00156`, to the [Location types](CodeSystem-location-types-cs.html) code system. Three are blood-service departments (collection, processing, and storage and issue of components). Eight are hospital departments: cardiology, burns, neurosurgery, oncohematology, neonatal pathology, cardiac ICU, neuro ICU and palliative care. Each code has Uzbek, Russian and English names. The FSH source and the pre-rendered JSON are kept in sync, and there are changelog entries in all three languages. The PR also moves the existing `00145` "Tish jarrohlik" to the end of the FSH file; it doesn't change it.

## Mechanical fixes applied

None. The new Uzbek displays already use the canonical `ʻ` (U+02BB). The orthography linter reports nothing on the new lines, and SUSHI builds with 0 errors and 0 warnings. The IG Publisher couldn't finish here: the container kills it for running out of memory, even with a 12 GB heap. So there are no QA results, and this review is source-only.

## Feedback

- **Duplicates of codes already in the same ValueSet.** [Location types VS](ValueSet-location-types-vs.html) already includes v3-RoleCode `NS` (neurosurgery unit, translated as "Отделение нейрохирургии"), `CCU` (coronary care unit, "Отделение коронарной терапии") and `NCCS` (neurology critical care and stroke unit). The new `00151` Neurosurgery, `00154` Cardiac ICU and `00155` Neuro ICU duplicate them, so the same department can now be coded two ways. Drop these codes or say why they differ. For `00150` Burns, include the international v3-RoleCode `BURN` (burn unit) in the ValueSet instead of a local code.
- **The Russian name of `00148` doesn't match the Uzbek and English.** "Qon komponentlarini saqlash va berish ekspeditsiyasi" and "Blood component storage and issue department" both cover issuing, but the Russian "Экспедиция хранения компонентов крови" leaves it out. It should be "Экспедиция хранения и выдачи компонентов крови".

## Questions for the author

- How does `00154` "Kardioreanimatsiya boʻlimi" differ from the existing `00062` "Shoshilinch kardiologiya va yurak reanimatsiyasi boʻlimi" (emergency cardiology and cardiac intensive care)? Are both department types used in Uzbek hospitals?
- Does `00146` "Qon tayyorlash" ("заготовка крови") mean taking blood from donors (collection) or the whole procurement unit? The English "Blood collection department" assumes collection.

## Screenshots

- `shot-1.png`: the new codes `00146`–`00156` with their uz/ru/en names, rendered from the pre-rendered CodeSystem JSON because the IG wasn't built.
