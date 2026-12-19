#ifndef OPENVR_OVERLAY_CONTAINER_H
#define OPENVR_OVERLAY_CONTAINER_H

#include "openvr_data.h"
#include <godot_cpp/classes/project_settings.hpp>
#include <godot_cpp/classes/sub_viewport_container.hpp>
#include <godot_cpp/templates/hash_set.hpp>
#include <godot_cpp/variant/transform3d.hpp>
#include <godot_cpp/variant/vector2.hpp>

namespace godot {
class OpenVROverlayContainer : public SubViewportContainer {
	GDCLASS(OpenVROverlayContainer, SubViewportContainer)

private:
	openvr_data *ovr;
	vr::VROverlayHandle_t overlay;
	int overlay_id;

	float overlay_width_in_meters;
	bool overlay_visible;
	int32_t overlay_sort_order;
	HashSet<vr::VROverlayFlags> initial_flags;

	String tracked_device_name;
	Transform3D absolute_position; // Used when tracked_device == ""
	Transform3D tracked_device_relative_position; // Used when tracked_device != ""
	vr::TrackedDeviceIndex_t overlay_transform_device_index;

	void on_frame_post_draw();
	void draw_overlay(const Ref<Texture2D> &p_texture);

	bool update_overlay_transform();
	bool get_overlay_transform_standing(Transform3D &r_transform);
	bool get_aim_ray(const StringName &p_tracker_name, Vector3 &r_origin, Vector3 &r_direction);
	bool compute_overlay_hit(const Vector3 &p_origin, const Vector3 &p_direction, Vector3 &r_hit, double &r_half_width, double &r_half_height, uint32_t &r_texture_width, uint32_t &r_texture_height);

protected:
	static void _bind_methods();

public:
	OpenVROverlayContainer();
	~OpenVROverlayContainer();

	void _notification(int p_what);

	bool get_flag(vr::VROverlayFlags p_flag);
	void set_flag(vr::VROverlayFlags p_flag, bool p_state);

	float get_overlay_width_in_meters();
	void set_overlay_width_in_meters(float p_new_size);

	bool is_overlay_visible();
	void set_overlay_visible(bool p_visible);

	Vector2 get_aim_hit_position(const StringName &p_tracker_name);

	int32_t get_overlay_sort_order();
	void set_overlay_sort_order(int32_t p_sort_order);

	String get_tracked_device_name();
	void set_tracked_device_name(String p_tracked_device_name);

	Transform3D get_absolute_position();
	void set_absolute_position(Transform3D p_position);

	Transform3D get_tracked_device_relative_position();
	void set_tracked_device_relative_position(Transform3D p_position);
};
} // namespace godot

VARIANT_ENUM_CAST(vr::VROverlayFlags);

#endif /* !OPENVR_OVERLAY_CONTAINER_H */
