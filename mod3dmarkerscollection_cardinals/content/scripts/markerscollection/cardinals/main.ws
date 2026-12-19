@addField(TDMC_Cache)
var cardinal_directions_oneliners: array<TDMCCD_Oneliner>;

@wrapMethod(TDMC_Cache)
function initialize() {
  var north, east, south, west: Vector;
  wrappedMethod();

  north = Vector(0, 10);
  south = -north;
  east = Vector(10, 0);
  west = -east;
  this.cardinal_directions_oneliners.Clear();
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("N", 20, north)
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("S", 20, south)
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("E", 20, east)
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("W", 20, west)
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("NE", 16, (north + east))
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("NW", 16, (north + west))
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("SE", 16, (south + east))
  );
  this.cardinal_directions_oneliners.PushBack(
    (new TDMCCD_Oneliner in this).prepare("SW", 16, (south + west))
  );
}

class TDMCCD_Oneliner extends SU_OnelinerEntity {
  default tag = "TDMCCD";

  function prepare(text: string, size: int, offset: Vector): TDMCCD_Oneliner {
    this.entity = thePlayer;
    this.offset = offset;
    this.text = "<font size='" + size + "'>" + text + "</font>";
    this.register();

    return this;
  }

  function getVisible(player_position: Vector): bool {
    return theGame.IsFocusModeActive() && super.getVisible(player_position);
  }

  function getScreenPosition(hud: CR4ScriptedHud, out screen_position: Vector): bool {
    var result: bool;

    result = super.getScreenPosition(hud, screen_position);
    if (result) {
      screen_position.Y = 24;
    }

    return result;
  }
}
