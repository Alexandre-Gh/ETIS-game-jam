/// @function random_point_in_rect(left, top, right, bottom)
/// @returns {struct} { x, y }
function RandomPointInRect(_left, _top, _right, _bottom){
    return {
        x: irandom_range(_left, _right),
        y: irandom_range(_top, _bottom)
    };

}