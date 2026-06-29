package com.werb.permissionschecker;

import android.app.Activity;
import androidx.core.app.ActivityCompat;

/* JADX INFO: loaded from: classes2.dex */
public class PermissionChecker {
    public static final int PERMISSION_REQUEST_CODE = 0;
    private Activity activity;
    private PermissionDialog dialog;
    private String[] permissions;

    public PermissionChecker(Activity activity) {
        this.activity = activity;
        this.dialog = new PermissionDialog(activity);
    }

    public boolean isLackPermissions(String[] strArr) {
        this.permissions = strArr;
        return new Checker(this.activity).lacksPermissions(strArr);
    }

    public void requestPermissions() {
        ActivityCompat.requestPermissions(this.activity, this.permissions, 0);
    }

    public void setTitle(String str) {
        this.dialog.setTitle(str);
    }

    public void setMessage(String str) {
        this.dialog.setMessage(str);
    }

    public boolean hasAllPermissionsGranted(int[] iArr) {
        for (int i : iArr) {
            if (i == -1) {
                return false;
            }
        }
        return true;
    }

    public void showDialog() {
        this.dialog.init();
        this.dialog.show();
    }
}
