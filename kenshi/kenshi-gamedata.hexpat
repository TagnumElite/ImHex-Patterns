/*
*/
#pragma author TagnumElite
#pragma description A template for reading Kenshi game files such as gamedata.base, *.mod
#pragma pattern_limit 1500000


import std.io;
import std.string;

using SizedString = std::string::SizedString<u32>;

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
    GAMESTATE_TOWN_INSTANCE_LIST,
    STATE,
    SAVED_STATE,
    INVENTORY_STATE,
    INVENTORY_ITEM_STATE,
    REPEATABLE_BUILDING_PART_SLOT,
    MATERIAL_SPEC,
    MATERIAL_SPECS_COLLECTION,
    CONTAINER,
    MATERIAL_SPECS_CLOTHING,
    GAMESTATE_BUILDING_INTERIOR,
    VENDOR_LIST,
    MATERIAL_SPECS_WEAPON,
    WEAPON_MANUFACTURER,
    SQUAD_TEMPLATE,
    ROAD,
    LOCATION_NODE,
    COLOR_DATA,
    CAMERA,
    MEDICAL_STATE,
    MEDICAL_PART_STATE,
    FOLIAGE_LAYER,
    FOLIAGE_MESH,
    GRASS,
    BUILDING_FUNCTIONALITY,
    DAY_SCHEDULE,
    NEW_GAME_STARTOFF,
    GAMESTATE_CRAFTING,
    CHARACTER_APPEARANCE,
    GAMESTATE_AI,
    WILDLIFE_BIRDS,
    MAP_FEATURES,
    DIPLOMATIC_ASSAULTS,
    SINGLE_DIPLOMATIC_ASSAULT,
    AI_PACKAGE,
    DIALOGUE_PACKAGE,
    GUN_DATA,
    HUMAN_CHARACTER,
    ANIMAL_CHARACTER,
    UNIQUE_SQUAD_TEMPLATE,
    FACTION_TEMPLATE,
    AI_SCHEDULE,
    WEATHER,
    SEASON,
    EFFECT,
    ITEM_PLACEMENT_GROUP,
    WORD_SWAPS,
    NEST,
    NEST_ITEM,
    CHARACTER_PHYSICS_ATTACHMENT,
    LIGHT,
    HEAD,
    BLUEPRINT,
    SHOP_TRADER_CLASS,
    FOLIAGE_BUILDING,
    FACTION_CAMPAIGN,
    GAMESTATE_TOWN,
    BIOME_GROUP,
    EFFECT_FOG_VOLUME,
    FARM_DATA,
    FARM_PART,
    ENVIRONMENT_RESOURCES,
    RACE_GROUP,
    ARTIFACTS,
    MAP_ITEM,
    BUILDINGS_SWAP,
    ITEMS_CULTURE,
    ANIMATION_EVENT,
    TUTORIAL,
    CROSSBOW,
    TERRAIN_DECALS,
    AMBIENT_SOUND,
    WORLD_EVENT_STATE,
    LIMB_REPLACEMENT,
    ANIMATION_FILE,
    ____XXX___,
    OBJECT_TYPE_MAX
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

struct Vector3<U> {
  U x, y, z;
};

using Vector3F = Vector3<float>;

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

struct Instance {
    SizedString name;
    SizedString target;
    Vector3F position;
    Quaternion rotation;
    s32 stateCount;
    SizedString stateName[stateCount];
};

struct Record {
    if (header.file_version >= 3) {
        u32 unknownInt1;
    }
    
    ItemType item_type;
    s32 item_id;
    SizedString item_name;
    
    if (header.file_version >= 7) {
        SizedString identifier;
    } else {
        std::error("Not Implemented");
    }
    
    if (header.file_version >= 15) {
        u32 flags;
    } else {
        std::error("Not Implemented");
    }
    
    Dictionary<bool> bools;
    Dictionary<float> floats;
    Dictionary<u32> ints;
    
    if (header.file_version > 8) {
        Dictionary<Vector3F> vectors;
        Dictionary<Quaternion> quaternions;
    }
    
    Dictionary<SizedString> strings;
    Dictionary<SizedString> filenames;
    
    s32 reference_count;
    Reference references[reference_count];
    u32 instanceCount;
    Instance instances[instanceCount];
};

Header header @ 0x00;
Record records[header.record_count] @ $;