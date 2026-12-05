#macro SCALE_CATCHUP_SPEED 0.2
#macro ROOM_START rMenu
#macro FIRST_LEVEL rLevel
#macro LEVEL_RESULT_DURATION 480
#macro CAMERA_WIDTH camera_get_view_width(view_camera[0])
#macro CAMERA_HEIGHT camera_get_view_height(view_camera[0])
#macro DISPLAY_WIDTH 480
#macro DISPLAY_HEIGHT 270
#macro device_mouse_x_to_gui function(){ return (-camera_get_view_x(view_camera[0]) + mouse_x) * ((DISPLAY_WIDTH * 2) / CAMERA_WIDTH)}
#macro device_mouse_y_to_gui function(){ return (-camera_get_view_y(view_camera[0]) + mouse_y) * ((DISPLAY_HEIGHT * 2) / CAMERA_HEIGHT)}
#macro IS_ON_WEB (os_browser != browser_not_a_browser)
// Mixagem fixa da música da fase: mantém o volume que ela tinha com os padrões do jogo.
// O volume do usuário (master e música) fica só no grupo de áudio.
#macro MUSIC_GAMEPLAY_MIX 0.7