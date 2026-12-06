# Android landscape export — alpha50

- The app setting and Android export preset both fix landscape: `project.godot` sets `window/handheld/orientation=0` (`SCREEN_LANDSCAPE`) and `export_presets.cfg` sets `screen/orientation=0`.
- The compact Android screen smoke asserts both settings and passed at 800×360 and 720×320.
- Push validation Actions run [47709719948](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47709719948), export job `146272315801`, passed all platform smokes and exported APK validation. The compiled `AndroidManifest.xml` gate printed: `PASS: exported APK manifest forces Android landscape orientation`.
- Release Actions run [47710014544](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47710014544), export job `146273264020`, publish job `146274174693`, published [v0.1.0-alpha.50](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.50).
- Downloaded arm64 APK size: 155,790,408 bytes; SHA-256: `66cbf91f1527e09e7bb296e21f43f6ac545ae447c1f1862a7580ba2a5296d316`. Published checksum matched and `unzip -t` reported no errors. Build manifest records `orientation=landscape` and source commit `46436b38278c15c6b9fde3f87d18c000bb0d8fec`.
- This verifies the export configuration and APK manifest. No physical Android handset was available for an orientation behavior claim.
