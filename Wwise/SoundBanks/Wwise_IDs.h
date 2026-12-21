/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Audiokinetic Wwise generated include file. Do not edit.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////

#ifndef __WWISE_IDS_H__
#define __WWISE_IDS_H__

#include <AK/SoundEngine/Common/AkTypes.h>

namespace AK
{
    namespace EVENTS
    {
        static const AkUniqueID CLOSE_DIARY = 207989427U;
        static const AkUniqueID COLLECTABLE = 1330284301U;
        static const AkUniqueID CORRECT_PUZZLE = 2805870888U;
        static const AkUniqueID DISCOVERY = 3663283413U;
        static const AkUniqueID FOOTSTEP = 1866025847U;
        static const AkUniqueID HEAL = 3448274447U;
        static const AkUniqueID INCORRECT_PUZZLE = 2198729253U;
        static const AkUniqueID JUMP = 3833651337U;
        static const AkUniqueID LAND = 674522502U;
        static const AkUniqueID OFF_PAUSE = 474894035U;
        static const AkUniqueID ON_PAUSE = 4046835429U;
        static const AkUniqueID OPEN_CHEST = 3966605691U;
        static const AkUniqueID OPEN_DIARY = 1351238925U;
        static const AkUniqueID PAGES_TURN = 1666598327U;
        static const AkUniqueID PICK_UP = 467838998U;
        static const AkUniqueID PLAY_AMBIENCE = 278617630U;
        static const AkUniqueID PLAY_MUSIC = 2932040671U;
        static const AkUniqueID PLAY_MUSIC_PUZZLE = 2649777630U;
        static const AkUniqueID SHOOT = 3038207054U;
        static const AkUniqueID SIMON_TILE = 1022773140U;
        static const AkUniqueID STOP_AMBIENCE = 2477713992U;
        static const AkUniqueID STOP_MUSIC = 2837384057U;
    } // namespace EVENTS

    namespace STATES
    {
        namespace PAUSE
        {
            static const AkUniqueID GROUP = 3092587493U;

            namespace STATE
            {
                static const AkUniqueID NONE = 748895195U;
                static const AkUniqueID PAUSE_OFF = 3967028551U;
                static const AkUniqueID PAUSE_ON = 3537680115U;
            } // namespace STATE
        } // namespace PAUSE

        namespace STATE_MUSIC
        {
            static const AkUniqueID GROUP = 1992488372U;

            namespace STATE
            {
                static const AkUniqueID ACTIVE = 58138747U;
                static const AkUniqueID CALM = 3753286132U;
                static const AkUniqueID NONE = 748895195U;
                static const AkUniqueID NORMAL = 1160234136U;
            } // namespace STATE
        } // namespace STATE_MUSIC

    } // namespace STATES

    namespace SWITCHES
    {
        namespace MATERIAL
        {
            static const AkUniqueID GROUP = 3865314626U;

            namespace SWITCH
            {
                static const AkUniqueID DIRT = 2195636714U;
                static const AkUniqueID GRASS = 4248645337U;
                static const AkUniqueID MOLD = 3178980849U;
                static const AkUniqueID PUDDLE = 2003927601U;
                static const AkUniqueID ROCK = 2144363834U;
                static const AkUniqueID TILE = 2637588553U;
                static const AkUniqueID WOOD = 2058049674U;
            } // namespace SWITCH
        } // namespace MATERIAL

        namespace NOTES_SIMON_SAY
        {
            static const AkUniqueID GROUP = 3769747503U;

            namespace SWITCH
            {
                static const AkUniqueID DO = 1836525774U;
                static const AkUniqueID LA = 1702304872U;
                static const AkUniqueID MI = 1685527071U;
                static const AkUniqueID SI = 1584861549U;
                static const AkUniqueID SOL = 544238365U;
            } // namespace SWITCH
        } // namespace NOTES_SIMON_SAY

        namespace SWITCH_MUSIC
        {
            static const AkUniqueID GROUP = 2963455281U;

            namespace SWITCH
            {
                static const AkUniqueID GARDEN = 278887670U;
                static const AkUniqueID MENU = 2607556080U;
                static const AkUniqueID MUSHROOM_CITY = 634771247U;
                static const AkUniqueID MUSHROOM_ENVIROMENT = 2396170625U;
                static const AkUniqueID PUZZLE_PUMPKIN = 1660104240U;
                static const AkUniqueID SIMON_SAYS = 3606429480U;
                static const AkUniqueID TUTORIAL = 3762955427U;
            } // namespace SWITCH
        } // namespace SWITCH_MUSIC

    } // namespace SWITCHES

    namespace GAME_PARAMETERS
    {
        static const AkUniqueID MASTER = 4056684167U;
        static const AkUniqueID MUSIC = 3991942870U;
        static const AkUniqueID SFX = 393239870U;
        static const AkUniqueID SS_AIR_FEAR = 1351367891U;
        static const AkUniqueID SS_AIR_FREEFALL = 3002758120U;
        static const AkUniqueID SS_AIR_FURY = 1029930033U;
        static const AkUniqueID SS_AIR_MONTH = 2648548617U;
        static const AkUniqueID SS_AIR_PRESENCE = 3847924954U;
        static const AkUniqueID SS_AIR_RPM = 822163944U;
        static const AkUniqueID SS_AIR_SIZE = 3074696722U;
        static const AkUniqueID SS_AIR_STORM = 3715662592U;
        static const AkUniqueID SS_AIR_TIMEOFDAY = 3203397129U;
        static const AkUniqueID SS_AIR_TURBULENCE = 4160247818U;
    } // namespace GAME_PARAMETERS

    namespace BANKS
    {
        static const AkUniqueID INIT = 1355168291U;
        static const AkUniqueID MAIN = 3161908922U;
    } // namespace BANKS

    namespace BUSSES
    {
        static const AkUniqueID MASTER = 4056684167U;
        static const AkUniqueID MUSIC = 3991942870U;
        static const AkUniqueID SFX = 393239870U;
    } // namespace BUSSES

    namespace AUDIO_DEVICES
    {
        static const AkUniqueID NO_OUTPUT = 2317455096U;
        static const AkUniqueID SYSTEM = 3859886410U;
    } // namespace AUDIO_DEVICES

}// namespace AK

#endif // __WWISE_IDS_H__
