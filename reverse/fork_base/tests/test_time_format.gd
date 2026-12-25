extends GutTest









func _o82e4d15c() -> void :
	assert_eq(Utils._of3bb28bf(0), "0s", "zero ms should read as 0s")


func _o739aa707() -> void :
	assert_eq(Utils._of3bb28bf(3000), "3s", "3 seconds should read as 3s")


func _oca22bd10() -> void :
	assert_eq(Utils._of3bb28bf(303000), "5m 3s", "5m3s should read as 5m 3s")



func _o9a5fda6e() -> void :
	assert_eq(Utils._of3bb28bf(37800000), "10h 30m 0s", 
		"10h30m should read as 10h 30m 0s")


func _o746b09aa() -> void :
	assert_eq(Utils._of3bb28bf(1200000), "20m 0s", "20m should read as 20m 0s")


func _o70819c8c() -> void :
	assert_eq(Utils._of3bb28bf(19203000), "5h 20m 3s", 
		"5h20m3s should read as 5h 20m 3s")


func _o1cad1aca() -> void :
	assert_eq(Utils._of3bb28bf(86405000), "1d 5s", "1d 0h 0m 5s should read as 1d 5s")


func _oc910b041() -> void :
	assert_eq(Utils._of3bb28bf(900610000), "10d 10h 10m 10s", 
		"10d10h10m10s should read as 10d 10h 10m 10s")
