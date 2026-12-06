# Arena HUD spacing and legibility — alpha11

The alpha10 800×360 captures recorded compressed mode controls and progress/status copy as an open defect. The follow-up alpha11 layout compacts the seven utility controls into one non-overlapping row, raises their font size from 8 to 10, and positions the progression label in the unused lower space of the health header. The tournament/boss status label remains below the controls.

Evidence: `android-{amber_beetle,ember_fox,moss_badger,river_otter}-knockout-outcome-frames-800x360.png` are fresh live 800×360 OpenGL captures for the four playable species. The mobile screen coverage smoke now checks each touch target stays in the viewport, the controls do not collide, and progression copy does not intersect the controls. CI will rerun this Android viewport smoke after push.

The arena still needs broader interaction/rest/transformation/evolution and applicable swim/flight species/state art coverage, procedural texture review, and physical-device haptic/performance checks. This HUD spacing fix does not close the Android polish gate.
