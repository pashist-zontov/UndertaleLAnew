var _data = video_draw();
var _status = _data[0];

if (_status == 0)
{
    var _surface = _data[1];

    draw_surface(_surface, 0, 0);
}
else if(_status == -2){
	 video_close()	
}
else{
	draw_self()
}
