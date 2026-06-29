package OooO0o0;

import android.content.Context;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.Size;

/* JADX INFO: loaded from: classes.dex */
public abstract class OooO0o {
    public static Size OooO00o(Context context) {
        Size size;
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int i = displayMetrics.widthPixels;
        int i2 = displayMetrics.heightPixels;
        Log.i("======", String.format("displayMetrics:%d x %d", Integer.valueOf(i), Integer.valueOf(i2)));
        if (i < i2) {
            int iMin = Math.min(i, 1080);
            size = ((double) (((float) i) / ((float) i2))) > 0.7d ? new Size(iMin, (int) ((iMin / 3.0f) * 4.0f)) : new Size(iMin, (int) ((iMin / 9.0f) * 16.0f));
        } else {
            int iMin2 = Math.min(i2, 1080);
            size = ((double) (((float) i2) / ((float) i))) > 0.7d ? new Size((int) ((iMin2 / 3.0f) * 4.0f), iMin2) : new Size((int) (((double) (iMin2 / 9.0f)) * 16.0d), iMin2);
        }
        Log.i("======", "mTargetSize:" + size.getWidth() + "," + size.getHeight());
        return size;
    }
}
