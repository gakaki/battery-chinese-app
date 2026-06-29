package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.UUID;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lt */
/* JADX INFO: compiled from: StatisticsPubDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0809lt extends AbstractC0810lu {
    public C0809lt() {
    }

    public C0809lt(AbstractC0810lu abstractC0810lu) {
        super(abstractC0810lu);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(new SimpleDateFormat("yyyyMMdd HHmmss").format(new Date()));
        stringBuffer.append(Operators.SPACE_STR);
        stringBuffer.append(UUID.randomUUID().toString());
        stringBuffer.append(Operators.SPACE_STR);
        if (stringBuffer.length() != 53) {
            return new byte[0];
        }
        byte[] bArrM2664a = C0729iu.m2664a(stringBuffer.toString());
        byte[] bArr2 = new byte[bArrM2664a.length + bArr.length];
        System.arraycopy(bArrM2664a, 0, bArr2, 0, bArrM2664a.length);
        System.arraycopy(bArr, 0, bArr2, bArrM2664a.length, bArr.length);
        return bArr2;
    }
}
