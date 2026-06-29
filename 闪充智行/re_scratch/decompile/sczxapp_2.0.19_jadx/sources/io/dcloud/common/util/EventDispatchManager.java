package io.dcloud.common.util;

import io.dcloud.common.DHInterface.ISysEventListener;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class EventDispatchManager {
    private static EventDispatchManager instance;
    private List<ActivityEventDispatchListener> dispatchListeners = new ArrayList();

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public interface ActivityEventDispatchListener {
        boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj);
    }

    private EventDispatchManager() {
    }

    public static EventDispatchManager getInstance() {
        if (instance == null) {
            synchronized (EventDispatchManager.class) {
                if (instance == null) {
                    instance = new EventDispatchManager();
                }
            }
        }
        return instance;
    }

    public void addListener(ActivityEventDispatchListener activityEventDispatchListener) {
        if (activityEventDispatchListener != null) {
            this.dispatchListeners.add(activityEventDispatchListener);
        }
    }

    public boolean dispatchEvent(ISysEventListener.SysEventType sysEventType, Object obj) {
        boolean zOnExecute = false;
        for (int size = this.dispatchListeners.size() - 1; size >= 0; size--) {
            zOnExecute = this.dispatchListeners.get(size).onExecute(sysEventType, obj);
            if (zOnExecute) {
                return zOnExecute;
            }
        }
        return zOnExecute;
    }

    public void removeListener(ActivityEventDispatchListener activityEventDispatchListener) {
        if (activityEventDispatchListener != null) {
            this.dispatchListeners.remove(activityEventDispatchListener);
        }
    }
}
