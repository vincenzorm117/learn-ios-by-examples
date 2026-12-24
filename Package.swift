// swift-tools-version: 6.2

// Each section is a folder holding its lessons, its quiz (quiz.swift) and
// worked answers (quiz_answers.swift).
//
// Every lesson is a small module holding one screen, a type named `Lesson`:
// a SwiftUI View or a UIKit UIViewController. The host app in App/ shows any
// of them: `./run 29` builds it, starts the Simulator and opens lesson 29.
// The Catalog module (Catalog/Catalog.swift, made by tools/make-catalog.swift)
// lists them all for the host app.
//
// To add a lesson, put its file in the section's folder, add its name to the
// list below, then run `swift tools/make-catalog.swift`.
//
// A quiz is a command-line program, named after its folder
// (quiz_05_controls_and_forms), that `./quiz 5` runs inside the Simulator.

import PackageDescription

// To build faster, list only the sections you are working on, such as
// ["02_views_and_modifiers"]. Leave it empty to build everything.
let onlySections: Set<String> = []

let sections: [(folder: String, lessons: [String])] = [
    ("01_first_app", [
        "001_hello_iphone",
        "002_how_the_host_app_works",
        "003_views_are_values",
        "004_modifiers",
        "005_devices_and_screens",
        "006_safe_area",
        "007_light_and_dark",
        "008_previews",
    ]),
    ("02_views_and_modifiers", [
        "009_text",
        "010_fonts_and_dynamic_type",
        "011_images_and_sf_symbols",
        "012_colors_and_styles",
        "013_buttons",
        "014_labels",
        "015_shapes",
        "016_backgrounds_and_overlays",
        "017_clipping_and_masks",
        "018_shadows_and_effects",
        "019_custom_views",
        "020_view_builders",
        "021_custom_modifiers",
        "022_conditional_content",
        "023_for_each",
        "024_glass_and_materials",
    ]),
    ("03_layout", [
        "025_stacks",
        "026_alignment_and_spacing",
        "027_frames",
        "028_spacer",
        "029_padding",
        "030_safe_area_insets",
        "031_ignoring_the_safe_area",
        "032_scroll_view",
        "033_lazy_stacks",
        "034_lazy_grids",
        "035_grid",
        "036_geometry_reader",
        "037_size_classes",
        "038_view_that_fits",
        "039_custom_layout",
        "040_scroll_targets",
    ]),
    ("04_state_and_data_flow", [
        "041_state",
        "042_binding",
        "043_observable",
        "044_bindable",
        "045_environment",
        "046_custom_environment",
        "047_observable_in_the_environment",
        "048_on_change",
        "049_task_modifier",
        "050_identity",
        "051_preferences",
        "052_focus_state",
        "053_app_storage",
        "054_scene_phase",
        "055_passing_models",
        "056_data_flow_together",
    ]),
    ("05_controls_and_forms", [
        "057_button_styles",
        "058_toggle",
        "059_picker",
        "060_picker_styles",
        "061_slider_and_stepper",
        "062_text_field",
        "063_keyboards_and_submit",
        "064_secure_field_and_text_editor",
        "065_date_picker",
        "066_color_picker",
        "067_form",
        "068_menu",
        "069_progress_and_gauge",
        "070_validation",
    ]),
    ("06_navigation", [
        "071_navigation_stack",
        "072_navigation_links",
        "073_navigation_path",
        "074_programmatic_navigation",
        "075_toolbars",
        "076_tab_view",
        "077_tabs_and_sidebars",
        "078_sheets",
        "079_sheet_detents",
        "080_full_screen_cover",
        "081_alerts",
        "082_confirmation_dialog",
        "083_popovers",
        "084_list",
        "085_list_sections_and_styles",
        "086_swipe_actions",
        "087_editing_lists",
        "088_refreshable",
        "089_searchable",
        "090_navigation_split_view",
    ]),
    ("07_animation_and_gestures", [
        "091_implicit_animation",
        "092_explicit_animation",
        "093_springs",
        "094_transitions",
        "095_matched_geometry",
        "096_phase_animator",
        "097_keyframe_animator",
        "098_animating_shapes",
        "099_symbol_effects",
        "100_content_transitions",
        "101_tap_and_long_press",
        "102_drag_gesture",
        "103_magnify_and_rotate",
        "104_combining_gestures",
        "105_scroll_transitions",
        "106_sensory_feedback",
    ]),
    ("08_networking_in_apps", [
        "107_async_image",
        "108_loading_states",
        "109_view_models_that_fetch",
        "110_errors_and_retry",
        "111_refreshing_data",
        "112_pagination",
        "113_cancelling_with_task",
        "114_caching_images",
        "115_mock_services",
        "116_networking_together",
    ]),
    ("09_persistence", [
        "117_user_defaults",
        "118_files_in_documents",
        "119_codable_files",
        "120_swiftdata_models",
        "121_swiftdata_queries",
        "122_swiftdata_editing",
        "123_swiftdata_relationships",
        "124_swiftdata_predicates_and_sorting",
        "125_swiftdata_in_memory",
        "126_keychain",
        "127_caches_and_file_protection",
        "128_persistence_together",
    ]),
    ("10_uikit_basics", [
        "129_view_controllers",
        "130_view_controller_lifecycle",
        "131_uiview",
        "132_frames_and_bounds",
        "133_auto_layout",
        "134_stack_views",
        "135_labels_and_buttons",
        "136_actions",
        "137_text_fields_and_the_keyboard",
        "138_images",
        "139_scroll_views",
        "140_gesture_recognizers",
        "141_uikit_animations",
        "142_navigation_controller",
        "143_presenting_view_controllers",
        "144_uikit_alerts",
    ]),
    ("11_uikit_lists", [
        "145_table_view",
        "146_table_cells",
        "147_cell_configurations",
        "148_diffable_table",
        "149_editing_tables",
        "150_collection_view",
        "151_compositional_layout",
        "152_list_layout",
        "153_diffable_collection",
        "154_registrations_and_headers",
        "155_self_sizing_cells",
        "156_search_controller",
    ]),
    ("12_bridging", [
        "157_uiview_in_swiftui",
        "158_coordinators",
        "159_view_controller_in_swiftui",
        "160_swiftui_in_uikit",
        "161_hosting_configuration",
        "162_observation_in_uikit",
    ]),
    ("13_device_and_system", [
        "163_photos_picker",
        "164_camera",
        "165_location",
        "166_maps",
        "167_map_annotations",
        "168_local_notifications",
        "169_haptics",
        "170_share_link",
        "171_opening_links",
        "172_web_views",
        "173_pasteboard",
        "174_device_and_screen",
        "175_speaking_text",
        "176_document_picker",
    ]),
    ("14_accessibility_and_localization", [
        "177_accessibility_labels",
        "178_traits_and_actions",
        "179_dynamic_type",
        "180_reduce_motion_and_contrast",
        "181_grouping_for_voiceover",
        "182_localization",
        "183_plurals_and_formatting",
        "184_right_to_left",
    ]),
    ("15_app_lifecycle", [
        "185_scene_phase_events",
        "186_app_delegate",
        "187_deep_links",
        "188_universal_links",
        "189_background_tasks",
        "190_state_restoration",
        "191_widgets",
        "192_app_intents",
    ]),
    ("16_programs", [
        "193_weather",
        "194_notes",
        "195_habit_tracker",
        "196_photo_journal",
        "197_expenses",
        "198_quiz_game",
    ]),
]

// Sections without a quiz.
let noQuiz: Set<String> = ["16_programs"]

var targets: [Target] = [
    .target(name: "QuizSupport", path: "QuizSupport"),
]
var allLessons: [Target.Dependency] = []

for (folder, lessons) in sections where onlySections.isEmpty || onlySections.contains(folder) {
    let hasQuiz = !noQuiz.contains(folder)

    // Every file is in exactly one target, so each target leaves out the files
    // that belong to the others.
    let everything = lessons.map { "\($0).swift" }
        + (hasQuiz ? ["quiz.swift", "quiz_answers.swift"] : [])

    for lesson in lessons {
        let file = "\(lesson).swift"
        targets.append(.target(
            name: lesson,
            path: folder,
            exclude: everything.filter { $0 != file },
            sources: [file]
        ))
        allLessons.append(.target(name: lesson))
    }

    if hasQuiz {
        targets.append(.executableTarget(
            name: "quiz_\(folder)",
            dependencies: ["QuizSupport"],
            path: folder,
            exclude: everything.filter { $0 != "quiz.swift" },
            sources: ["quiz.swift"]
        ))
    }
}

targets.append(.target(name: "Catalog", dependencies: allLessons, path: "Catalog"))

let package = Package(
    name: "LearnIOSByExamples",
    platforms: [.iOS(.v26), .macOS(.v26)],
    products: [
        .library(name: "Catalog", targets: ["Catalog"]),
    ],
    targets: targets
)
