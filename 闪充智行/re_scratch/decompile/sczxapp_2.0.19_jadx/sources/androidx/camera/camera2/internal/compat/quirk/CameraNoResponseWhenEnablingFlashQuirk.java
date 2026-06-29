package androidx.camera.camera2.internal.compat.quirk;

import android.hardware.camera2.CameraCharacteristics;
import android.os.Build;
import androidx.camera.camera2.internal.compat.CameraCharacteristicsCompat;
import androidx.camera.core.internal.compat.quirk.UseTorchAsFlashQuirk;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
class CameraNoResponseWhenEnablingFlashQuirk implements UseTorchAsFlashQuirk {
    CameraNoResponseWhenEnablingFlashQuirk() {
    }

    static boolean load(CameraCharacteristicsCompat characteristics) {
        return "SAMSUNG".equals(Build.BRAND.toUpperCase(Locale.US)) && Build.MODEL.toUpperCase(Locale.US).startsWith("SM-N920") && ((Integer) characteristics.get(CameraCharacteristics.LENS_FACING)).intValue() == 1;
    }
}
