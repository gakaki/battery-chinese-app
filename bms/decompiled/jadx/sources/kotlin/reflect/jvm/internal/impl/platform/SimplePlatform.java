package kotlin.reflect.jvm.internal.impl.platform;

import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: compiled from: TargetPlatform.kt */
/* JADX INFO: loaded from: classes2.dex */
public abstract class SimplePlatform {
    private final String platformName;
    private final TargetPlatformVersion targetPlatformVersion;

    public TargetPlatformVersion getTargetPlatformVersion() {
        return this.targetPlatformVersion;
    }

    public String toString() {
        String targetName = getTargetName();
        if (targetName.length() <= 0) {
            return this.platformName;
        }
        return this.platformName + " (" + targetName + Operators.BRACKET_END;
    }

    public String getTargetName() {
        return getTargetPlatformVersion().getDescription();
    }
}
