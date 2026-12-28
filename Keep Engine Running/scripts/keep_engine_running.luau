-- No Start 0.1.0. Keep a running engine on when the player leaves the driver seat.
local N=vise.native
local keep="VEHICLE::SET_VEHICLE_KEEP_ENGINE_ON_WHEN_ABANDONED"
local owned={}
local ready,failed=false,false
local lastVehicle,lastPed=nil,nil
local pending=nil
local elapsed,sinceSweep=0,0
local function call(name,sig,...)
    return N.call(name,sig,...)
end
local function exists(entity)
    return entity~=nil and N.handle_valid(entity)
        and call("ENTITY::DOES_ENTITY_EXIST","h->b",entity)==true
end
local function release(vehicle)
    if exists(vehicle) then call(keep,"h,b->",vehicle,false) end
    owned[vehicle]=nil
end
local function cleanup()
    for vehicle in owned do pcall(release,vehicle) end
    table.clear(owned)
end
local function tick(dt)
    if not N.available() then return end
    if not ready then
        for _,name in {keep,"PLAYER::PLAYER_PED_ID","PED::GET_VEHICLE_PED_IS_USING",
            "VEHICLE::GET_PED_IN_VEHICLE_SEAT","VEHICLE::GET_IS_VEHICLE_ENGINE_RUNNING",
            "ENTITY::DOES_ENTITY_EXIST"} do
            assert(N.resolve(name),"Required native unavailable: "..name)
        end
        ready=true
        vise.log("No Start 0.1.0 ready - keep running engines on during normal exits")
    end
    local step=if type(dt)=="number" and dt>=0 and dt<1 then dt else 1/60
    elapsed+=step
    sinceSweep+=step
    if elapsed<0.08 then return end
    local delta=elapsed
    elapsed=0
    local ped=call("PLAYER::PLAYER_PED_ID","->h")
    if not exists(ped) then lastVehicle=nil lastPed=nil pending=nil return end
    if lastPed and lastPed~=ped then
        cleanup()
        lastVehicle=nil pending=nil
    end
    lastPed=ped
    local vehicle=call("PED::GET_VEHICLE_PED_IS_USING","h,b->h",ped,false)
    local driving=exists(vehicle) and call("VEHICLE::GET_PED_IN_VEHICLE_SEAT","h,i32->h",vehicle,-1)==ped
    if driving then
        if call("VEHICLE::GET_IS_VEHICLE_ENGINE_RUNNING","h->b",vehicle) then
            call(keep,"h,b->",vehicle,true)
            if not owned[vehicle] then vise.log("No Start enabled for player's running vehicle") end
            owned[vehicle]=ped
        end
        pending=nil
    else
        vehicle=nil
    end
    if lastVehicle and lastVehicle~=vehicle and owned[lastVehicle] then
        pending={vehicle=lastVehicle,seconds=0}
    end
    lastVehicle=vehicle
    if pending then
        pending.seconds+=delta
        if pending.seconds>=2 then
            if exists(pending.vehicle) then
                local running=call("VEHICLE::GET_IS_VEHICLE_ENGINE_RUNNING","h->b",pending.vehicle)
                vise.log("No Start exit check - engine running: "..tostring(running))
            end
            pending=nil
        end
    end
    if sinceSweep>=1 then
        sinceSweep=0
        for tracked,driver in owned do
            if not exists(tracked) then owned[tracked]=nil
            else
                local occupant=call("VEHICLE::GET_PED_IN_VEHICLE_SEAT","h,i32->h",tracked,-1)
                if exists(occupant) and occupant~=driver then release(tracked) end
            end
        end
    end
end
vise.on_tick(function(dt)
    if failed then return end
    local ok,err=pcall(tick,dt)
    if not ok then
        failed=true
        cleanup()
        vise.log("No Start disabled after error: "..tostring(err))
    end
end)
vise.on_unload(function(reason)
    if reason~="shutdown" then cleanup() end
end)
