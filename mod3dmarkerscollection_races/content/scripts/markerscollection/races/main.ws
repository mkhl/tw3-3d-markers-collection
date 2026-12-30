@addField(TDMC_Cache)
var races_oneliners: array<TDMCHR_Oneliner>;
@addField(TDMC_Cache)
var boatrace_oneliner: TDMCBR_Oneliner;

@wrapMethod(TDMC_Cache)
function initialize() {
  wrappedMethod();

  races_oneliners.Clear();
  this.boatrace_oneliner =(new TDMCBR_Oneliner in this).prepare();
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
    if (thePlayer.GetIsHorseRacing()) {
      this.races_oneliners[k].lookForCloserMapPin(thePlayer.GetWorldPosition());
    }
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

@wrapMethod(CBoatRacingGateEntity)
function SetIsActive(val : bool) {
  var cache: TDMC_Cache = TDMC_CacheGet();

  wrappedMethod(val);

  if (val) {
    cache.boatrace_oneliner.activateGate(this);
  } else {
    cache.boatrace_oneliner.deactivateGate(this);
  }
}

class TDMCBR_Oneliner extends TDMC_Oneliner {
  default tag = "TDMCBR";
  
  private var gate: CBoatRacingGateEntity;

  function prepare(): TDMCBR_Oneliner {
    this.setText("<img src='img://icons/markers/icon_race_boat.png' height='32' width='32' />");
    this.offset = Vector(0, 0, 1.0);

    return this;
  }
  
  function activateGate(next: CBoatRacingGateEntity) {
    this.gate = next;
    this.position = next.GetWorldPosition();
    if (this.is_registered) {
      this.update();
    } else {
      this.register();
    }
  }

  function deactivateGate(last: CBoatRacingGateEntity) {
    if (this.gate == last) {
      this.unregister();
    }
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

  // protected function setPositionIfCloser(
  //   player_position: Vector,
  //   out other: SCommonMapPinInstance
  // ) {
  //   // if (!other.isHighlighted) return;

  //   super.setPositionIfCloser(player_position, other);
  // }
}
