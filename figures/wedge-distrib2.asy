size(15cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

pair v1 = (4,1);
pair v2 = (1.6,2);
pair w = (-2,3.3);

picture base;
picture west, east;

filldraw(west, origin--v1--(v1+v2)--(v1+v2+w)--(v1+w)--w--cycle, lightgray, blue);
filldraw(west, origin--v1--(v1+v2)--cycle, lightred, red+1.2);
draw(west, v1--v1+w, blue);

filldraw(east, origin--(v1+v2)--(v1+v2+w)--(v1+w)--w--cycle, lightgray, deepgreen);
filldraw(east, shift(w)*(origin--v1--(v1+v2)--cycle), lightred, red+1.2);
draw(east, origin--v1--(v1+v2), dashed + blue);

dot(base, origin);
dot(base, v1);
dot(base, v1+v2);
dot(base, w);
dot(base, v1+w);
dot(base, v1+v2+w);

add(west, base);
add(east, base);

label(west, "$\boxed{\mathbf{v}_1 \wedge \mathbf{w} + \mathbf{v}_2 \wedge \mathbf{w}}$", (3,-1.5));
label(east, "$\boxed{(\mathbf{v}_1 + \mathbf{v}_2) \wedge \mathbf{w}}$", (3,-1.5));

add(west);
add(shift(12,0)*east);
