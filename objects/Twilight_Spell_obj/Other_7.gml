if global.HighScore >= 10000 {
	room_goto(Ending)
}

if global.Time_Travel_Points > 0 and global.HighScore < 10000 {
	room_goto(UpgradeRoom)
} if global.Time_Travel_Points <= 0 and global.HighScore < 10000{
	room_goto(Room1)
}