if (stateMachine.state != PLAYER_STATE.FREE)
{
	exit;
}

CollectPaper();
other.collected = true;
array_push(global.run.collectedPaperIds, other.id);
var dust = CreateDust(vfx_item, other.x, other.y);
dust.depth = -9999;
PlayRandomSound(sfx_ui_collectible_01, sfx_ui_collectible_02, sfx_ui_collectible_03);
with (oHUD)
{
	xScale = 1.2;
	yScale = 1.2;
}