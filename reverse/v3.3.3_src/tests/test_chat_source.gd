extends GutTest











func _oaa500132() -> void :
	assert_eq(Utils._o1108a66f("-May-"), "")
	assert_eq(Utils._oc9739bcf("-May-"), "-May-")
	assert_eq(Utils._o46a4f0d4("-May-"), "-May-")


func _o2f81f04a() -> void :
	var _0: String = "[Global W1]--May-"

	assert_eq(Utils._o1108a66f(_0), "[Global W1]")
	assert_eq(Utils._oc9739bcf(_0), "-May-")
	assert_eq(Utils._o46a4f0d4(_0), "-May-")


func _o6ec2d290() -> void :
	assert_eq(Utils._o1108a66f("[Global W4]-Player"), "[Global W4]")
	assert_eq(Utils._o46a4f0d4("[Global W4]-Player"), "Player")


func _obb103844() -> void :
	assert_eq(Utils._o1108a66f("[To -May-]"), "[To -May-]")
	assert_eq(Utils._oc9739bcf("[To -May-]"), "")


func _oc0f0ae3a() -> void :
	assert_eq(Utils._o46a4f0d4("[W4] -May-"), "-May-")
