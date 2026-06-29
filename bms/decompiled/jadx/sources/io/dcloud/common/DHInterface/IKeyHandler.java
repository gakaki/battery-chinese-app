package io.dcloud.common.DHInterface;

import android.view.KeyEvent;
import io.dcloud.common.DHInterface.ISysEventListener;

/* JADX INFO: loaded from: classes.dex */
public interface IKeyHandler {
    boolean onKeyEventExecute(ISysEventListener.SysEventType sysEventType, int i, KeyEvent keyEvent);
}
