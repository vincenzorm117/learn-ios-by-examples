# Learn iOS by examples

198 small iPhone screens, in order. Each one teaches a single new thing about building iOS apps, and builds only on the ones before it. After each section, a quiz of small coding challenges lets you test yourself. The course covers SwiftUI first, then UIKit, how the two fit together, the device and system features apps use, and how an app lives on the phone.

This course follows on from [Learn Swift by examples](https://github.com/vincenzorm117/learn-swift-by-examples), which covers the language itself. It uses modern Swift (Swift 6.2 or later, in the Swift 6 language mode) and iOS 26 or later.

## Getting started

Install [Xcode](https://apps.apple.com/app/xcode/id497799835) and open it once, so it can install its components and the iOS Simulator (or run `xcodebuild -runFirstLaunch` and `xcodebuild -downloadPlatform iOS`). Then open a lesson by its number:

```sh
./run 1
./run 41
```

The script builds a small host app, starts the iPhone Simulator, and opens the lesson. Anything the lesson prints appears in the terminal; press Control-C to stop watching (the app stays open in the Simulator). `./run` with no number opens the host app on its list of every lesson, where you can tap through them all.

The first run builds every lesson, which takes a few minutes; after that, runs are quick. To build faster, list only the sections you want in `onlySections` at the top of `Package.swift`, then run `swift tools/make-catalog.swift`.

To use another simulator: `LESSON_DEVICE="iPhone Air" ./run 41`. To see the list of simulators: `xcrun simctl list devices available`.

## How the lessons fit in one app

An iOS app is a bundle that has to be built, signed and installed, so it would be slow to make a separate app for each lesson. Instead:

- every lesson is one file, and one small module, holding one screen: a public type named `Lesson`, either a SwiftUI `View` or a UIKit `UIViewController`;
- the Catalog module (`Catalog/Catalog.swift`, written by `tools/make-catalog.swift`) lists every lesson;
- the host app in `App/` shows the lesson it is asked for. You can also open `App/LessonsHost.xcodeproj` in Xcode and run it from there, and use SwiftUI previews in any lesson file.

The host app owns the app-level parts (the `App`, its scene, its Info.plist). Lessons about those parts, such as app lifecycle and deep links, explain the app-level code and show its effects from inside the lesson.

To check a screen automatically, `LESSON_SNAPSHOT=shot.png ./run 41` waits a few seconds, saves a screenshot, prints the lesson's output and quits it.

## Layout

```text
01_first_app/
    001_hello_iphone.swift
    ...
    quiz.swift            # ./quiz 1
    quiz_answers.swift
02_views_and_modifiers/
...
App/                      # the host app: LessonsHost.xcodeproj
Catalog/                  # the list of lessons, made by tools/make-catalog.swift
QuizSupport/              # the checker the quizzes use
tools/
Package.swift             # one module for each lesson, one program for each quiz
```

To add a lesson of your own, put the file in a section folder, add its name to that section's list in `Package.swift`, and run `swift tools/make-catalog.swift`.

## How to use a lesson

1. Open the file and read the comment at the top, then the code.
2. Guess what the screen will show, then run it, and try it out in the Simulator.
3. Uncomment the lines marked `ERROR`, one at a time, and read what the compiler says. The comment gives the compiler's message.
4. Do the `TRY IT` exercise at the bottom.

The Simulator can't do everything a phone can. It has no haptics, the camera depends on your Mac, and location is simulated (`xcrun simctl location booted set 51.5,-0.12`). The lessons say when this matters.

## Quizzes

Each section but the last ends with a quiz. A quiz is a small program that runs inside the Simulator without a screen, so it checks the code behind an app: models, navigation logic, formatting, persistence, layout and drawing.

```sh
./quiz 5      # check quiz 5
./quiz 5 3    # check only challenge 3, with everything it prints
```

1. Open the quiz file in the section folder, such as `05_controls_and_forms/quiz.swift`.
2. Replace each `todo()` with your own code. Every challenge names the lesson to go back to if you are stuck.
3. Run the quiz as often as you like. It lists each challenge as `ok`, `todo` or `FAILED`, and shows your score.

Worked answers are next to each quiz, in `quiz_answers.swift`. To start a quiz again, run `git restore 05_controls_and_forms/quiz.swift`.

## Lessons

- [First app](#first-app) (001-008)
- [Views and modifiers](#views-and-modifiers) (009-024)
- [Layout](#layout) (025-040)
- [State and data flow](#state-and-data-flow) (041-056)
- [Controls and forms](#controls-and-forms) (057-070)
- [Navigation](#navigation) (071-090)
- [Animation and gestures](#animation-and-gestures) (091-106)
- [Networking in apps](#networking-in-apps) (107-116)
- [Persistence](#persistence) (117-128)
- [UIKit basics](#uikit-basics) (129-144)
- [UIKit lists](#uikit-lists) (145-156)
- [Bridging UIKit and SwiftUI](#bridging-uikit-and-swiftui) (157-162)
- [Device and system](#device-and-system) (163-176)
- [Accessibility and localization](#accessibility-and-localization) (177-184)
- [App lifecycle](#app-lifecycle) (185-192)
- [Programs](#programs) (193-198)

### First app

- [001](01_first_app/001_hello_iphone.swift) Hello, iPhone
- [002](01_first_app/002_how_the_host_app_works.swift) How the host app works
- [003](01_first_app/003_views_are_values.swift) Views are values
- [004](01_first_app/004_modifiers.swift) Modifiers
- [005](01_first_app/005_devices_and_screens.swift) Devices and screens
- [006](01_first_app/006_safe_area.swift) The safe area
- [007](01_first_app/007_light_and_dark.swift) Light and dark
- [008](01_first_app/008_previews.swift) Previews

**Quiz 1:** [16 challenges](01_first_app/quiz.swift) ([answers](01_first_app/quiz_answers.swift))

### Views and modifiers

- [009](02_views_and_modifiers/009_text.swift) Text
- [010](02_views_and_modifiers/010_fonts_and_dynamic_type.swift) Fonts and Dynamic Type
- [011](02_views_and_modifiers/011_images_and_sf_symbols.swift) Images and SF Symbols
- [012](02_views_and_modifiers/012_colors_and_styles.swift) Colors and styles
- [013](02_views_and_modifiers/013_buttons.swift) Buttons
- [014](02_views_and_modifiers/014_labels.swift) Label
- [015](02_views_and_modifiers/015_shapes.swift) Shapes
- [016](02_views_and_modifiers/016_backgrounds_and_overlays.swift) Backgrounds and overlays
- [017](02_views_and_modifiers/017_clipping_and_masks.swift) Clipping and masks
- [018](02_views_and_modifiers/018_shadows_and_effects.swift) Shadows and effects
- [019](02_views_and_modifiers/019_custom_views.swift) Custom views
- [020](02_views_and_modifiers/020_view_builders.swift) @ViewBuilder
- [021](02_views_and_modifiers/021_custom_modifiers.swift) Custom ViewModifiers
- [022](02_views_and_modifiers/022_conditional_content.swift) Conditional content
- [023](02_views_and_modifiers/023_for_each.swift) ForEach
- [024](02_views_and_modifiers/024_glass_and_materials.swift) Glass and materials

**Quiz 2:** [18 challenges](02_views_and_modifiers/quiz.swift) ([answers](02_views_and_modifiers/quiz_answers.swift))

### Layout

- [025](03_layout/025_stacks.swift) Stacks
- [026](03_layout/026_alignment_and_spacing.swift) Alignment and spacing
- [027](03_layout/027_frames.swift) Frames
- [028](03_layout/028_spacer.swift) Spacer
- [029](03_layout/029_padding.swift) Padding
- [030](03_layout/030_safe_area_insets.swift) Safe area insets
- [031](03_layout/031_ignoring_the_safe_area.swift) Ignoring the safe area
- [032](03_layout/032_scroll_view.swift) ScrollView
- [033](03_layout/033_lazy_stacks.swift) Lazy stacks
- [034](03_layout/034_lazy_grids.swift) LazyVGrid and LazyHGrid
- [035](03_layout/035_grid.swift) Grid
- [036](03_layout/036_geometry_reader.swift) GeometryReader and onGeometryChange
- [037](03_layout/037_size_classes.swift) Size classes
- [038](03_layout/038_view_that_fits.swift) ViewThatFits
- [039](03_layout/039_custom_layout.swift) A custom Layout
- [040](03_layout/040_scroll_targets.swift) Scroll targets

**Quiz 3:** [17 challenges](03_layout/quiz.swift) ([answers](03_layout/quiz_answers.swift))

### State and data flow

- [041](04_state_and_data_flow/041_state.swift) @State: values a view owns
- [042](04_state_and_data_flow/042_binding.swift) @Binding: sharing state with a child view
- [043](04_state_and_data_flow/043_observable.swift) @Observable: a model class SwiftUI watches
- [044](04_state_and_data_flow/044_bindable.swift) @Bindable: bindings to a model's properties
- [045](04_state_and_data_flow/045_environment.swift) Environment values: settings that flow down
- [046](04_state_and_data_flow/046_custom_environment.swift) Custom environment values with @Entry
- [047](04_state_and_data_flow/047_observable_in_the_environment.swift) @Observable models in the environment
- [048](04_state_and_data_flow/048_on_change.swift) onChange: doing something when a value changes
- [049](04_state_and_data_flow/049_task_modifier.swift) .task: async work tied to a view
- [050](04_state_and_data_flow/050_identity.swift) Identity: when state is kept or lost
- [051](04_state_and_data_flow/051_preferences.swift) Preferences: passing values up the tree
- [052](04_state_and_data_flow/052_focus_state.swift) @FocusState: which field has the keyboard
- [053](04_state_and_data_flow/053_app_storage.swift) @AppStorage: state that survives a relaunch
- [054](04_state_and_data_flow/054_scene_phase.swift) scenePhase: active, inactive and background
- [055](04_state_and_data_flow/055_passing_models.swift) Passing models down a hierarchy
- [056](04_state_and_data_flow/056_data_flow_together.swift) Data flow: putting it together

**Quiz 4:** [22 challenges](04_state_and_data_flow/quiz.swift) ([answers](04_state_and_data_flow/quiz_answers.swift))

### Controls and forms

- [057](05_controls_and_forms/057_button_styles.swift) Button styles
- [058](05_controls_and_forms/058_toggle.swift) Toggle
- [059](05_controls_and_forms/059_picker.swift) Picker
- [060](05_controls_and_forms/060_picker_styles.swift) Picker styles
- [061](05_controls_and_forms/061_slider_and_stepper.swift) Slider and Stepper
- [062](05_controls_and_forms/062_text_field.swift) TextField
- [063](05_controls_and_forms/063_keyboards_and_submit.swift) Keyboards and submit
- [064](05_controls_and_forms/064_secure_field_and_text_editor.swift) SecureField and TextEditor
- [065](05_controls_and_forms/065_date_picker.swift) DatePicker
- [066](05_controls_and_forms/066_color_picker.swift) ColorPicker
- [067](05_controls_and_forms/067_form.swift) Form
- [068](05_controls_and_forms/068_menu.swift) Menu
- [069](05_controls_and_forms/069_progress_and_gauge.swift) ProgressView and Gauge
- [070](05_controls_and_forms/070_validation.swift) Validation

**Quiz 5:** [22 challenges](05_controls_and_forms/quiz.swift) ([answers](05_controls_and_forms/quiz_answers.swift))

### Navigation

- [071](06_navigation/071_navigation_stack.swift) NavigationStack
- [072](06_navigation/072_navigation_links.swift) Links with values
- [073](06_navigation/073_navigation_path.swift) NavigationPath
- [074](06_navigation/074_programmatic_navigation.swift) Navigating in code
- [075](06_navigation/075_toolbars.swift) Toolbars
- [076](06_navigation/076_tab_view.swift) TabView
- [077](06_navigation/077_tabs_and_sidebars.swift) Tabs and sidebars
- [078](06_navigation/078_sheets.swift) Sheets
- [079](06_navigation/079_sheet_detents.swift) Sheet detents
- [080](06_navigation/080_full_screen_cover.swift) Full-screen covers
- [081](06_navigation/081_alerts.swift) Alerts
- [082](06_navigation/082_confirmation_dialog.swift) Confirmation dialogs
- [083](06_navigation/083_popovers.swift) Popovers
- [084](06_navigation/084_list.swift) List
- [085](06_navigation/085_list_sections_and_styles.swift) Sections and list styles
- [086](06_navigation/086_swipe_actions.swift) Swipe actions
- [087](06_navigation/087_editing_lists.swift) Editing lists
- [088](06_navigation/088_refreshable.swift) Pull to refresh
- [089](06_navigation/089_searchable.swift) Search
- [090](06_navigation/090_navigation_split_view.swift) NavigationSplitView

**Quiz 6:** [17 challenges](06_navigation/quiz.swift) ([answers](06_navigation/quiz_answers.swift))

### Animation and gestures

- [091](07_animation_and_gestures/091_implicit_animation.swift) Implicit animation
- [092](07_animation_and_gestures/092_explicit_animation.swift) Explicit animation
- [093](07_animation_and_gestures/093_springs.swift) Springs
- [094](07_animation_and_gestures/094_transitions.swift) Transitions
- [095](07_animation_and_gestures/095_matched_geometry.swift) matchedGeometryEffect
- [096](07_animation_and_gestures/096_phase_animator.swift) PhaseAnimator
- [097](07_animation_and_gestures/097_keyframe_animator.swift) KeyframeAnimator
- [098](07_animation_and_gestures/098_animating_shapes.swift) Animating shapes
- [099](07_animation_and_gestures/099_symbol_effects.swift) Symbol effects
- [100](07_animation_and_gestures/100_content_transitions.swift) Content transitions
- [101](07_animation_and_gestures/101_tap_and_long_press.swift) Tap and long press
- [102](07_animation_and_gestures/102_drag_gesture.swift) DragGesture
- [103](07_animation_and_gestures/103_magnify_and_rotate.swift) Magnify and rotate
- [104](07_animation_and_gestures/104_combining_gestures.swift) Combining gestures
- [105](07_animation_and_gestures/105_scroll_transitions.swift) Scroll transitions
- [106](07_animation_and_gestures/106_sensory_feedback.swift) Sensory feedback

**Quiz 7:** [17 challenges](07_animation_and_gestures/quiz.swift) ([answers](07_animation_and_gestures/quiz_answers.swift))

### Networking in apps

- [107](08_networking_in_apps/107_async_image.swift) AsyncImage: pictures from the web
- [108](08_networking_in_apps/108_loading_states.swift) Loading states as an enum
- [109](08_networking_in_apps/109_view_models_that_fetch.swift) View models that fetch
- [110](08_networking_in_apps/110_errors_and_retry.swift) Errors and a Retry button
- [111](08_networking_in_apps/111_refreshing_data.swift) Refreshing data
- [112](08_networking_in_apps/112_pagination.swift) Pagination: loading more at the end
- [113](08_networking_in_apps/113_cancelling_with_task.swift) Search as you type with .task(id:)
- [114](08_networking_in_apps/114_caching_images.swift) Caching images in an actor
- [115](08_networking_in_apps/115_mock_services.swift) Mock services: a live version and a mock
- [116](08_networking_in_apps/116_networking_together.swift) Networking, putting it together

**Quiz 8:** [17 challenges](08_networking_in_apps/quiz.swift) ([answers](08_networking_in_apps/quiz_answers.swift))

### Persistence

- [117](09_persistence/117_user_defaults.swift) UserDefaults: small settings that last
- [118](09_persistence/118_files_in_documents.swift) Files in the Documents folder
- [119](09_persistence/119_codable_files.swift) Saving Codable values to a file
- [120](09_persistence/120_swiftdata_models.swift) SwiftData models and the container
- [121](09_persistence/121_swiftdata_queries.swift) @Query: a live list from the store
- [122](09_persistence/122_swiftdata_editing.swift) Editing: insert, change, delete, and autosave
- [123](09_persistence/123_swiftdata_relationships.swift) Relationships between models
- [124](09_persistence/124_swiftdata_predicates_and_sorting.swift) #Predicate and SortDescriptor
- [125](09_persistence/125_swiftdata_in_memory.swift) In-memory containers for previews and tests
- [126](09_persistence/126_keychain.swift) The Keychain: storing a secret
- [127](09_persistence/127_caches_and_file_protection.swift) Caches, backups and file protection
- [128](09_persistence/128_persistence_together.swift) Persistence, putting it together

**Quiz 9:** [18 challenges](09_persistence/quiz.swift) ([answers](09_persistence/quiz_answers.swift))

### UIKit basics

- [129](10_uikit_basics/129_view_controllers.swift) View controllers
- [130](10_uikit_basics/130_view_controller_lifecycle.swift) The view controller lifecycle
- [131](10_uikit_basics/131_uiview.swift) UIView
- [132](10_uikit_basics/132_frames_and_bounds.swift) Frames and bounds
- [133](10_uikit_basics/133_auto_layout.swift) Auto Layout with anchors
- [134](10_uikit_basics/134_stack_views.swift) UIStackView
- [135](10_uikit_basics/135_labels_and_buttons.swift) UILabel and UIButton
- [136](10_uikit_basics/136_actions.swift) Actions: UIAction closures and target-action
- [137](10_uikit_basics/137_text_fields_and_the_keyboard.swift) UITextField and the keyboard
- [138](10_uikit_basics/138_images.swift) UIImageView and SF Symbols
- [139](10_uikit_basics/139_scroll_views.swift) UIScrollView
- [140](10_uikit_basics/140_gesture_recognizers.swift) Gesture recognizers
- [141](10_uikit_basics/141_uikit_animations.swift) UIKit animations
- [142](10_uikit_basics/142_navigation_controller.swift) UINavigationController
- [143](10_uikit_basics/143_presenting_view_controllers.swift) Presenting view controllers
- [144](10_uikit_basics/144_uikit_alerts.swift) UIAlertController

**Quiz 10:** [22 challenges](10_uikit_basics/quiz.swift) ([answers](10_uikit_basics/quiz_answers.swift))

### UIKit lists

- [145](11_uikit_lists/145_table_view.swift) UITableView
- [146](11_uikit_lists/146_table_cells.swift) Table cells: dequeuing and reuse
- [147](11_uikit_lists/147_cell_configurations.swift) Cell content configurations
- [148](11_uikit_lists/148_diffable_table.swift) Diffable data sources for tables
- [149](11_uikit_lists/149_editing_tables.swift) Editing tables: swipe actions and reordering
- [150](11_uikit_lists/150_collection_view.swift) UICollectionView
- [151](11_uikit_lists/151_compositional_layout.swift) Compositional layout
- [152](11_uikit_lists/152_list_layout.swift) List layout
- [153](11_uikit_lists/153_diffable_collection.swift) Diffable data sources for collections
- [154](11_uikit_lists/154_registrations_and_headers.swift) Cell registrations and section headers
- [155](11_uikit_lists/155_self_sizing_cells.swift) Self-sizing cells
- [156](11_uikit_lists/156_search_controller.swift) UISearchController

**Quiz 11:** [21 challenges](11_uikit_lists/quiz.swift) ([answers](11_uikit_lists/quiz_answers.swift))

### Bridging UIKit and SwiftUI

- [157](12_bridging/157_uiview_in_swiftui.swift) UIViewRepresentable: a UIKit view in SwiftUI
- [158](12_bridging/158_coordinators.swift) Coordinators: UIKit talking back to SwiftUI
- [159](12_bridging/159_view_controller_in_swiftui.swift) UIViewControllerRepresentable: a whole UIKit screen
- [160](12_bridging/160_swiftui_in_uikit.swift) UIHostingController: SwiftUI inside UIKit
- [161](12_bridging/161_hosting_configuration.swift) UIHostingConfiguration: SwiftUI cells in a collection view
- [162](12_bridging/162_observation_in_uikit.swift) Observation in UIKit

**Quiz 12:** [14 challenges](12_bridging/quiz.swift) ([answers](12_bridging/quiz_answers.swift))

### Device and system

- [163](13_device_and_system/163_photos_picker.swift) Picking photos
- [164](13_device_and_system/164_camera.swift) The camera
- [165](13_device_and_system/165_location.swift) Location
- [166](13_device_and_system/166_maps.swift) Maps
- [167](13_device_and_system/167_map_annotations.swift) Map markers and annotations
- [168](13_device_and_system/168_local_notifications.swift) Local notifications
- [169](13_device_and_system/169_haptics.swift) Haptics
- [170](13_device_and_system/170_share_link.swift) ShareLink
- [171](13_device_and_system/171_opening_links.swift) Opening links
- [172](13_device_and_system/172_web_views.swift) Web views
- [173](13_device_and_system/173_pasteboard.swift) The pasteboard
- [174](13_device_and_system/174_device_and_screen.swift) The device and the screen
- [175](13_device_and_system/175_speaking_text.swift) Speaking text
- [176](13_device_and_system/176_document_picker.swift) Picking documents

**Quiz 13:** [18 challenges](13_device_and_system/quiz.swift) ([answers](13_device_and_system/quiz_answers.swift))

### Accessibility and localization

- [177](14_accessibility_and_localization/177_accessibility_labels.swift) Accessibility labels, values and hints
- [178](14_accessibility_and_localization/178_traits_and_actions.swift) Traits and custom actions
- [179](14_accessibility_and_localization/179_dynamic_type.swift) Dynamic Type
- [180](14_accessibility_and_localization/180_reduce_motion_and_contrast.swift) Reduce Motion and Increase Contrast
- [181](14_accessibility_and_localization/181_grouping_for_voiceover.swift) Grouping for VoiceOver
- [182](14_accessibility_and_localization/182_localization.swift) Localization
- [183](14_accessibility_and_localization/183_plurals_and_formatting.swift) Plurals and formatting
- [184](14_accessibility_and_localization/184_right_to_left.swift) Right-to-left layout

**Quiz 14:** [19 challenges](14_accessibility_and_localization/quiz.swift) ([answers](14_accessibility_and_localization/quiz_answers.swift))

### App lifecycle

- [185](15_app_lifecycle/185_scene_phase_events.swift) Scene phase events
- [186](15_app_lifecycle/186_app_delegate.swift) The app delegate
- [187](15_app_lifecycle/187_deep_links.swift) Deep links
- [188](15_app_lifecycle/188_universal_links.swift) Universal links
- [189](15_app_lifecycle/189_background_tasks.swift) Background tasks
- [190](15_app_lifecycle/190_state_restoration.swift) State restoration with SceneStorage
- [191](15_app_lifecycle/191_widgets.swift) Widgets
- [192](15_app_lifecycle/192_app_intents.swift) App Intents

**Quiz 15:** [18 challenges](15_app_lifecycle/quiz.swift) ([answers](15_app_lifecycle/quiz_answers.swift))

### Programs

- [193](16_programs/193_weather.swift) Program: weather
- [194](16_programs/194_notes.swift) Program: notes
- [195](16_programs/195_habit_tracker.swift) Program: habit tracker
- [196](16_programs/196_photo_journal.swift) Program: photo journal
- [197](16_programs/197_expenses.swift) Program: expenses
- [198](16_programs/198_quiz_game.swift) Program: quiz game
