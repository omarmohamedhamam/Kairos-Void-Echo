extends Camera2D

# دالة لعمل الاهتزاز
func shake_camera(duration: float, intensity: float):
	# إنشاء الـ Tween الخاص بالاهتزاز
	var tween = get_tree().create_tween()
	
	# عمل حركة عشوائية سريعة عدة مرات
	for i in range(4):
		var shake_offset = Vector2(randf_range(-intensity, intensity), randf_range(-intensity, intensity))
		tween.tween_property(self, "offset", shake_offset, duration / 20)
	
	# إعادة الكاميرا لمكانها الأصلي بعد انتهاء الاهتزاز
	tween.tween_property(self, "offset", Vector2.ZERO, duration / 20)
