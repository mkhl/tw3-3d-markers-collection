@addField(TDMC_Cache)
var races_oneliners: array<TDMCHR_Oneliner>;

@wrapMethod(TDMC_Cache)
function initialize() {
  wrappedMethod();

  races_oneliners.Clear();
  this.races_oneliners.PushBack((new TDMCHR_Oneliner in this).prepare(
    "icon_race_boat.png",
    'BoatRace',
    this.local_map_pins
  ));
  this.races_oneliners.PushBack((new TDMCHR_Oneliner in this).prepare(
    "icon_race.png",
    'HorseRace',
    this.local_map_pins
  ));
  this.races_oneliners.PushBack((new TDMCHR_Oneliner in this).prepare(
    "icon_race_dummy.png",
    'HorseRaceDummy',
    this.local_map_pins
  ));
  this.races_oneliners.PushBack((new TDMCHR_Oneliner in this).prepare(
    "icon_race_target.png",
    'HorseRaceTarget',
    this.local_map_pins
  ));
}

@wrapMethod(TDMC_Cache)
function cacheLocalMapPins() {
  var k: int;
  wrappedMethod();

  for (k = 0; k < this.races_oneliners.Size(); k += 1) {
    this.races_oneliners[k].updateMapPinsCache(this.local_map_pins);
  }
}

@wrapMethod(TDMC_Cache)
function onIntervalFast() {
  var k: int;
  wrappedMethod();

  for (k = 0; k < this.races_oneliners.Size(); k += 1) {
    this.races_oneliners[k].lookForCloserMapPin(thePlayer.GetWorldPosition());
  }
}

class TDMCHR_Oneliner extends TDMC_OnelinerUnique {
  default tag = "TDMCHR";

  private var visible_type: name;

  function prepare(
    icon: string,
    visible_type: name,
    out local_map_pins: array<SCommonMapPinInstance>
  ): TDMCHR_Oneliner {
    this.visible_type = visible_type;
    this.setText("<img src='img://icons/markers/" + icon + "' height='32' width='32' />");
    this.offset = Vector(0, 0, 1.0);

    this.updateMapPinsCache(local_map_pins);
    return this;
  }

  protected function shouldMapPinBeCached(out pin: SCommonMapPinInstance): bool {
    return pin.type == this.visible_type;
  }
}
