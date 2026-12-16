extends Control

var page := "home"

func _ready():
    build_ui()

func build_ui():
    for child in get_children():
        child.queue_free()

    var background = ColorRect.new()
    background.color = Color("#101426")
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var layout = VBoxContainer.new()
    layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layout.offset_left = 30
    layout.offset_right = -30
    layout.offset_top = 30
    layout.offset_bottom = -30
    layout.add_theme_constant_override("separation", 20)
    add_child(layout)

    var title = Label.new()
    title.text = "NEXORA VR  /  " + page.to_upper()
    title.add_theme_font_size_override("font_size", 32)
    title.add_theme_color_override("font_color", Color("#8de8ff"))
    layout.add_child(title)

    var description = Label.new()
    description.text = get_page_text()
    description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    description.add_theme_font_size_override("font_size", 20)
    layout.add_child(description)

    var spacer = Control.new()
    spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
    layout.add_child(spacer)

    var navigation = HBoxContainer.new()
    navigation.add_theme_constant_override("separation", 10)
    layout.add_child(navigation)

    for item in ["Home", "VR Preview", "Apps", "Settings", "About"]:
        var button = Button.new()
        button.text = item
        button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        button.custom_minimum_size.y = 55
        button.pressed.connect(
            navigate_to.bind(item.to_lower().replace(" ", "_"))
        )
        navigation.add_child(button)

func get_page_text() -> String:
    match page:
        "home":
            return "Welcome to Nexora VR. Your smartphone-based VR launcher."
        "vr_preview":
            return "VR Preview\n\nCardboard-style VR support is planned. Stereo rendering and headset calibration are not implemented yet."
        "apps":
            return "Apps\n\n360 Gallery — planned\nVR Player — planned"
        "settings":
            return "Settings\n\nDisplay: Mobile landscape\nRenderer: Compatibility"
        "about":
            return "Nexora VR\n\nA VR launcher prototype made with Godot 4."
    return ""

func navigate_to(destination: String):
    page = destination
    build_ui()
