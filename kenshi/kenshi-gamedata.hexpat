/*
*/
#pragma author TagnumElite
#pragma description A template for reading Kenshi game files such as gamedata.base, *.mod

// Still a WIP

import std.io;
import std.string;

using SizedString = std::string::SizedString<u32>;

enum ItemLoadFlags : u32 {
    MODIFIED,
    RENAMED
};

enum ItemType: s32 {
    BUILDING,
    CHARACTER,
    WEAPON,
    ARMOUR,
    ITEM,
    ANIMAL_ANIMATION,
    ATTACHMENT,
    RACE,
    LOCATION,
    WAR_SAVESTATE,
    FACTION,
    NULL_ITEM,
    ZONE_MAP,
    TOWN,
    WORLDAP_CHARACTER,
    CHARACTER_APPEARANCE_OLD,
    LOCATIONAL_DAMAGE,
    COMBAT_TECHNIQUE,
    DIALOGUE,
    DIALOGUE_LINE,
    TECHTREE,
    RESEARCH,
    AI_TASK,
    AI_STATE,
    ANIMATION,
    STATS,
    PERSONALITY,
    CONSTANTS,
    BIOMES,
    BUILDING_PART,
    INSTANCE_COLLECTION,
    DIALOG_ACTION,
    TEMPORARY_INFO,
    MOD_FILENAME,
    PLATOON,
    GAMESTATE_BUILDING,
    GAMESTATE_CHARACTER,
    GAMESTATE_FACTION,
    GAMESTATE_TOWN_INSTANCE_LIST = 38,
    STATE = 39,
    SAVED_STATE = 40,
    INVENTORY_STATE = 41,
    INVENTORY_ITEM_STATE = 42,
    REPEATABLE_BUILDING_PART_SLOT = 43,
    MATERIAL_SPEC = 44,
    MATERIAL_SPECS_COLLECTION = 45,
    CONTAINER = 46,
    MATERIAL_SPECS_CLOTHING = 47,
    GAMESTATE_BUILDING_INTERIOR = 48,
    VENDOR_LIST = 49,
    MATERIAL_SPECS_WEAPON = 50,
    WEAPON_MANUFACTURER = 51,
    SQUAD_TEMPLATE = 52,
    ROAD = 53,
    LOCATION_NODE = 54,
    COLOR_DATA = 55,
    CAMERA = 56,
    MEDICAL_STATE = 57,
    MEDICAL_PART_STATE = 58,
    FOLIAGE_LAYER = 59,
    FOLIAGE_MESH = 60,
    GRASS = 61,
    BUILDING_FUNCTIONALITY = 62,
    DAY_SCHEDULE = 63,
    NEW_GAME_STARTOFF = 64,
    GAMESTATE_CRAFTING = 65,
    CHARACTER_APPEARANCE = 66,
    GAMESTATE_AI = 67,
    WILDLIFE_BIRDS = 68,
    MAP_FEATURES = 69,
    DIPLOMATIC_ASSAULTS = 70,
    SINGLE_DIPLOMATIC_ASSAULT = 71,
    AI_PACKAGE = 72,
    DIALOGUE_PACKAGE = 73,
    GUN_DATA = 74,
    HUMAN_CHARACTER = 75,
    ANIMAL_CHARACTER = 76,
    UNIQUE_SQUAD_TEMPLATE = 77,
    FACTION_TEMPLATE = 78,
    AI_SCHEDULE = 79,
    WEATHER = 80,
    SEASON = 81,
    EFFECT = 82,
    ITEM_PLACEMENT_GROUP = 83,
    WORD_SWAPS = 84,
    NEST = 85,
    NEST_ITEM = 86,
    CHARACTER_PHYSICS_ATTACHMENT = 87,
    LIGHT = 88,
    HEAD = 89,
    BLUEPRINT = 90,
    SHOP_TRADER_CLASS = 91,
    FOLIAGE_BUILDING = 92,
    FACTION_CAMPAIGN = 93,
    GAMESTATE_TOWN = 94,
    BIOME_GROUP = 95,
    EFFECT_FOG_VOLUME = 96,
    FARM_DATA = 97,
    FARM_PART = 98,
    ENVIRONMENT_RESOURCES = 99,
    RACE_GROUP = 100,
    ARTIFACTS = 101,
    MAP_ITEM = 102,
    BUILDINGS_SWAP = 103,
    ITEMS_CULTURE = 104,
    ANIMATION_EVENT = 105,
    TUTORIAL = 106,
    CROSSBOW = 107,
    TERRAIN_DECALS = 108,
    AMBIENT_SOUND = 109,
    WORLD_EVENT_STATE = 110,
    LIMB_REPLACEMENT = 111,
    ANIMATION_FILE = 112,
    ____XXX___ = 113,
    OBJECT_TYPE_MAX = 114
};

struct MergeEntry {
    SizedString file_name;
    u32 version1;
    u32 version2;
};

struct DeleteRequest {
    SizedString file_name;
    u32 version;
    SizedString csv;
};

struct Vector3 {
  float x, y, z;
};

struct Quaternion {
  float x, y, z, w;
};

struct Header {
    u32 file_version;
    
    if (file_version < 8 || file_version > 17) {
        std::error("Unsupported file version: {}", file_version);
    }
    
    if (file_version >= 17) {
        u32 optional_end_offset;
    }
    
    if (file_version > 15) {
        u32 mod_version;
        SizedString author;
        SizedString description;
        SizedString dependencies;
        SizedString references;
    }
    
    s32 last_id;
    s32 record_count;
};

struct Field<Type> {
    SizedString key;
    Type value;
};

struct Dictionary<Type> {
    s32 count;
    Field<Type> fields[count];
};

struct Test {
    if (header.file_version < 8) {
        $ += 0x08;
    }
    SizedString reference_id;
    if (header.file_version >= 10) {
        s32 x, y, z;
    } else {
        s32 x;
    }
};

struct Reference {
    SizedString key;
    s32 count;
    Test test[count];
};

struct Record {
    std::print("A: {}", $);
    if (header.file_version >= 3) {
        $ += 0x04;
    }
    
    std::print("B: {}", $);
    ItemType item_type;
    std::print("C: {}", $);
    s32 item_id;
    std::print("D: {}", $);
    SizedString item_name;
    std::print("E: {}", $);
    
    if (header.file_version >= 7) {
        SizedString identifier;
    } else {
        //SizedString identifier = ""; TODO
        std::error("Not Implemented");
    }
    std::print("F: {}", $);
    
    if (header.file_version >= 15) {
        u32 flags;
    } else {
        std::error("Not Implemented");
    }
    std::print("G: {}", $);
    Dictionary<bool> bools;
    Dictionary<float> floats;
    Dictionary<u32> ints;
    
    if (header.file_version > 8) {
        Dictionary<Vector3> vectors;
        Dictionary<Quaternion> quaternions;
    }
    
    Dictionary<SizedString> strings;
    Dictionary<SizedString> filenames;
    
    s32 reference_count;
    Reference references[reference_count];
    $ += 0x04; //. Whats mising here?
};

Header header @ 0x00;
Record records[header.record_count] @ $;