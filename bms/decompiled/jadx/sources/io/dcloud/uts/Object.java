package io.dcloud.uts;

import java.util.ArrayList;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Object.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001f\u0010\u0003\u001a\u00020\u00042\u0012\u0010\u0005\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00070\u0006\"\u00020\u0007¢\u0006\u0002\u0010\b¨\u0006\t"}, m7526d2 = {"Lio/dcloud/uts/Object;", "", "()V", "assign", "Lio/dcloud/uts/UTSJSONObject;", "arguments", "", "Lio/dcloud/uts/IUTSObject;", "([Lio/dcloud/uts/IUTSObject;)Lio/dcloud/uts/UTSJSONObject;", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class Object {
    public static final Object INSTANCE = new Object();

    private Object() {
    }

    public final UTSJSONObject assign(IUTSObject... arguments) {
        Intrinsics.checkNotNullParameter(arguments, "arguments");
        UTSJSONObject uTSJSONObject = new UTSJSONObject();
        ArrayList arrayList = new ArrayList(arguments.length);
        for (IUTSObject iUTSObject : arguments) {
            uTSJSONObject.mergeOther(iUTSObject);
            arrayList.add(Unit.INSTANCE);
        }
        return uTSJSONObject;
    }
}
