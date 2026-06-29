package io.dcloud.p036e.p038c;

import io.dcloud.common.DHInterface.IPdrModule;
import io.dcloud.common.DHInterface.IPdrModulesInfo;
import io.dcloud.p036e.p041e.C2076a;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: io.dcloud.e.c.f */
/* JADX INFO: loaded from: classes2.dex */
public class C2067f implements IPdrModulesInfo {
    @Override // io.dcloud.common.DHInterface.IPdrModulesInfo
    public Map<String, Class<? extends IPdrModule>> getPdrModuleMap() {
        HashMap map = new HashMap();
        map.put("commit", C2076a.class);
        return map;
    }
}
