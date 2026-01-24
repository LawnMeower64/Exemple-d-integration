draw_set_colour(#CDCDCD);
draw_set_font(fnt_txt1);
draw_set_halign(fa_right);
draw_set_valign(fa_top);

var t = "" + string(minutes) + ":" + string(seconds) + ":" + string(ms);

draw_text(view_xport + 350, view_yport + 100, t);