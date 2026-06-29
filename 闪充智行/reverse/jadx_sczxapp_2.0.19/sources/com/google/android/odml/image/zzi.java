package com.google.android.odml.image;

import android.media.Image;

/* JADX INFO: compiled from: com.google.android.odml:image@@1.0.0-beta1 */
/* JADX INFO: loaded from: classes2.dex */
final class zzi implements zzg {
    private final Image zza;
    private final ImageProperties zzb;

    /* JADX WARN: Removed duplicated region for block: B:10:0x0024  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public zzi(android.media.Image r4) {
        /*
            r3 = this;
            r3.<init>()
            r3.zza = r4
            com.google.android.odml.image.zzb r0 = new com.google.android.odml.image.zzb
            r0.<init>()
            r1 = 3
            r0.zzb(r1)
            int r4 = r4.getFormat()
            int r1 = android.os.Build.VERSION.SDK_INT
            r2 = 23
            if (r1 < r2) goto L24
            r1 = 42
            if (r4 != r1) goto L1e
            r4 = 1
            goto L32
        L1e:
            r1 = 41
            if (r4 != r1) goto L24
            r4 = 2
            goto L32
        L24:
            r1 = 35
            if (r4 == r1) goto L31
            r1 = 256(0x100, float:3.59E-43)
            if (r4 == r1) goto L2e
            r4 = 0
            goto L32
        L2e:
            r4 = 9
            goto L32
        L31:
            r4 = 7
        L32:
            r0.zza(r4)
            com.google.android.odml.image.ImageProperties r4 = r0.zzc()
            r3.zzb = r4
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.odml.image.zzi.<init>(android.media.Image):void");
    }

    public final Image zza() {
        return this.zza;
    }

    @Override // com.google.android.odml.image.zzg
    public final ImageProperties zzb() {
        return this.zzb;
    }

    @Override // com.google.android.odml.image.zzg
    public final void zzc() {
        this.zza.close();
    }
}
