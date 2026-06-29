package com.taobao.accs.utl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class e extends RomInfoCollecter {
    @Override // com.taobao.accs.utl.RomInfoCollecter
    public String collect() {
        String strG = UtilityImpl.g();
        return (strG != null || this.mNextCollecter == null) ? strG : this.mNextCollecter.collect();
    }
}
