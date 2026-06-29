package OooO0o0;

import OooO0oo.C0169OooO00o;
import android.graphics.Bitmap;
import android.media.MediaPlayer;
import java.util.List;

/* JADX INFO: renamed from: OooO0o0.OooO0O0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0158OooO0O0 implements OooO0OO.OooO00o {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ C0161OooO0o0 f43OooO00o;

    public C0158OooO0O0(C0161OooO0o0 c0161OooO0o0) {
        this.f43OooO00o = c0161OooO0o0;
    }

    @Override // OooO0OO.OooO00o
    public final void OooO00o(Bitmap bitmap, List list) {
        MediaPlayer mediaPlayer;
        C0169OooO00o c0169OooO00o = this.f43OooO00o.OooOOO0;
        synchronized (c0169OooO00o) {
            if (c0169OooO00o.f70OooO0Oo && (mediaPlayer = c0169OooO00o.f68OooO0O0) != null) {
                mediaPlayer.start();
            }
            if (c0169OooO00o.f71OooO0o0) {
                c0169OooO00o.f69OooO0OO.vibrate(200L);
            }
        }
        OooO0OO.OooO00o oooO00o = this.f43OooO00o.OooOO0O;
        if (oooO00o != null) {
            oooO00o.OooO00o(bitmap, list);
        }
    }
}
