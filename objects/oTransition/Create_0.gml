progress = 0;
progressSpeed = 0.025;
roomChanged = false;

// Uniforms
uProgress = shader_get_uniform(shTransition, "uProgress");
uRoomChanged = shader_get_uniform(shTransition, "uRoomChanged");

audio_play_sound(sfx_ui_screenslide, 0, false);

OnTransition = function(){};
owner = noone;