package twzzz.visuals;
import java.util.WeakHashMap;
import viewpoint.api.*;
import viewpoint.api.models.ModelRef;
import viewpoint.api.lua.LuaExport;
import zombie.iso.IsoObject;

@LuaExport
public final class Visuals implements Addon {
    private static final WeakHashMap<IsoObject,Integer> kinds = new WeakHashMap<>();
    private static AddonModels models;
    private final ModelRef[][] water = new ModelRef[6][16];
    private ModelRef scarecrow;
    public static void mark(IsoObject object, int kind) {
        if (models == null || object == null || kind < 0 || kind > 7) return;
        Integer before = kinds.get(object);
        if ((before == null ? 0 : before.intValue()) == kind) return;
        if (kind == 0) kinds.remove(object); else kinds.put(object, kind);
        models.changed(object);
    }
    public void enable(AddonContext context) {
        models = context.models();
        String[] sprites = new String[49];
        for(int i=0;i<32;i++) sprites[i]="tabas_bath_water_01_"+i;
        for(int i=0;i<16;i++) sprites[i+32]="location_shop_mall_01_"+(64+i);
        sprites[48]="location_farm_accesories_01_36";
        for(int i=0;i<6;i++) for(int j=0;j<16;j++)
            water[i][j]=models.model("salt"+i+"part"+j,0,0,0,0,1);
        scarecrow=models.model("twscarecrow",0,0,0,0,1);
        models.provide(this::pick,sprites);
    }
    private ModelRef pick(Object o,String sprite) {
        Integer value=kinds.get(o);
        if(value==null) return ModelRef.NONE;
        int k=value.intValue();
        if(k==7) return sprite.startsWith("location_") ? scarecrow : ModelRef.NONE;
        if(!sprite.startsWith("tabas_bath_water_01_")) return ModelRef.NONE;
        int i=Integer.parseInt(sprite.substring(20));
        return water[k-1][i%16];
    }
    public void disable(){ models=null; kinds.clear(); }
}
