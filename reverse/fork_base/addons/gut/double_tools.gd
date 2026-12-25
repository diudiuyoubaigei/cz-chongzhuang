var _occ21a4ee = ""
var subpath = ""
var singleton_name = null
var is_partial = null

var _o6ee5c521: WeakRef = null
var _oa6c8ca7d: WeakRef = null
var spy_ref: WeakRef = null
var gut_ref: WeakRef = null
var _of56a1995: WeakRef = null
var _oad9526e5 = {}

const _o605eeb4d = "!__gut__no__default__value__!"
func _init(_0 = null):
	if (_0 != null):
		var _1 = _0._oad9526e5
		_oad9526e5 = _0._oad9526e5
		_o6ee5c521 = weakref(_0)
		_occ21a4ee = _1._occ21a4ee
		subpath = _1.subpath
		_oa6c8ca7d = _o64731a00(_1.stubber)
		spy_ref = _o64731a00(_1.spy)
		gut_ref = _o64731a00(_1.gut)
		_of56a1995 = _o64731a00(_1.singleton)
		singleton_name = _1.singleton_name
		is_partial = _1.is_partial

		if (gut_ref.get_ref() != null):
			gut_ref.get_ref()._od4b3391a()._o0340e29c(_o6ee5c521.get_ref())


func _oea0acece(_2, _3):
	var _4 = _oa6c8ca7d.get_ref()._oac7b788c(_o6ee5c521.get_ref(), _2, _3)
	if (_4 != null):
		_4 = _4.bindv(_3)
		return _4
	return _4


func _o64731a00(_5):
	if (_5 == -1):
		return weakref(null)
	else:
		return weakref(instance_from_id(_5))


func _o2a81aa87(_6, _7):
	if (_oa6c8ca7d.get_ref() != null):
		return _oa6c8ca7d.get_ref()._o61f838e6(_o6ee5c521.get_ref(), _6, _7)
	else:
		return false


func _odfb1529b(_8, _9):
	if (_oa6c8ca7d.get_ref() == null):
		return

	var _10 = _oea0acece(_8, _9)
	if (_10 != null):
		return await _10.call()
	else:
		return _oa6c8ca7d.get_ref()._o6e3735b5(_o6ee5c521.get_ref(), _8, _9)


func _oa5b54404(_11, _12):
	if (spy_ref.get_ref() != null):
		spy_ref.get_ref().add_call(_o6ee5c521.get_ref(), _11, _12)


func default_val(_13, _14):
	if (_oa6c8ca7d.get_ref() == null):
		return null
	else:
		var _15 = _oa6c8ca7d.get_ref().get_default_value(_o6ee5c521.get_ref(), _13, _14)
		return _15


func get_singleton():
	var _16 = _of56a1995.get_ref()
	if (_16 == null):
		push_error("Trying to get a singleton reference on a non-singleton double: ", 
			_oad9526e5.singleton_name, "/", _oad9526e5.singleton)
	return _16
