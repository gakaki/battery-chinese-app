package io.dcloud.common.DHInterface.message.action;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class PermissionRequestAction implements IAction {
    public static String TYPE_COMPLETE = "complete";
    public static String TYPE_CONFIRM = "confirm";
    public static String TYPE_REQUEST = "request";
    private String[] permissions;
    private final String type;

    private PermissionRequestAction(String str, String[] strArr) {
        this.type = str;
        this.permissions = strArr;
    }

    public static PermissionRequestAction obtain(String str, String[] strArr) {
        return new PermissionRequestAction(str, strArr);
    }

    public String[] getPermissions() {
        return this.permissions;
    }

    public String getType() {
        return this.type;
    }
}
