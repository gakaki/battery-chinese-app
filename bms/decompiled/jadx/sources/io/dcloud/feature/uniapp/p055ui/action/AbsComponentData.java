package io.dcloud.feature.uniapp.p055ui.action;

import android.view.View;
import com.taobao.weex.dom.CSSShorthand;
import com.taobao.weex.dom.WXAttr;
import com.taobao.weex.dom.WXEvent;
import com.taobao.weex.dom.WXStyle;
import com.taobao.weex.utils.WXUtils;
import io.dcloud.feature.uniapp.dom.AbsAttr;
import io.dcloud.feature.uniapp.dom.AbsCSSShorthand;
import io.dcloud.feature.uniapp.dom.AbsEvent;
import io.dcloud.feature.uniapp.dom.AbsStyle;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AbsComponentData<T extends View> {
    protected AbsAttr mAttributes;
    private AbsCSSShorthand mBorders;
    public String mComponentType;
    protected AbsEvent mEvents;
    private AbsCSSShorthand mMargins;
    private AbsCSSShorthand mPaddings;
    public String mParentRef;
    public String mRef;
    protected AbsStyle mStyles;
    protected long renderObjectPr = 0;

    /* JADX INFO: renamed from: io.dcloud.feature.uniapp.ui.action.AbsComponentData$1 */
    static /* synthetic */ class C22901 {
        static final /* synthetic */ int[] $SwitchMap$io$dcloud$feature$uniapp$dom$AbsCSSShorthand$TYPE;

        static {
            int[] iArr = new int[AbsCSSShorthand.TYPE.values().length];
            $SwitchMap$io$dcloud$feature$uniapp$dom$AbsCSSShorthand$TYPE = iArr;
            try {
                iArr[AbsCSSShorthand.TYPE.MARGIN.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$io$dcloud$feature$uniapp$dom$AbsCSSShorthand$TYPE[AbsCSSShorthand.TYPE.PADDING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$io$dcloud$feature$uniapp$dom$AbsCSSShorthand$TYPE[AbsCSSShorthand.TYPE.BORDER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public AbsComponentData(String str, String str2, String str3) {
        this.mRef = str;
        this.mComponentType = str2;
        this.mParentRef = str3;
    }

    private void addBorder(CSSShorthand.EDGE edge, float f) {
        if (this.mBorders == null) {
            this.mBorders = new CSSShorthand();
        }
        this.mBorders.set(edge, f);
    }

    private void addMargin(CSSShorthand.EDGE edge, float f) {
        if (this.mMargins == null) {
            this.mMargins = new CSSShorthand();
        }
        this.mMargins.set(edge, f);
    }

    private void addPadding(CSSShorthand.EDGE edge, float f) {
        if (this.mPaddings == null) {
            this.mPaddings = new CSSShorthand();
        }
        this.mPaddings.set(edge, f);
    }

    public final void addAttr(Map<String, Object> map) {
        if (map == null || map.isEmpty()) {
            return;
        }
        AbsAttr absAttr = this.mAttributes;
        if (absAttr == null) {
            this.mAttributes = new WXAttr(map, 0);
        } else {
            absAttr.putAll(map);
        }
    }

    public final void addEvent(Set<String> set) {
        if (set == null || set.isEmpty()) {
            return;
        }
        if (this.mEvents == null) {
            this.mEvents = new WXEvent();
        }
        this.mEvents.addAll(set);
    }

    public final void addShorthand(Map<String, String> map) {
        String key;
        CSSShorthand.EDGE edge;
        CSSShorthand.EDGE edge2;
        CSSShorthand.EDGE edge3;
        if (map == null || map.isEmpty()) {
            return;
        }
        Iterator<Map.Entry<String, String>> it = map.entrySet().iterator();
        while (it.hasNext()) {
            key = it.next().getKey();
            key.hashCode();
            key.hashCode();
            switch (key) {
                case "borderRightWidth":
                    edge = CSSShorthand.EDGE.RIGHT;
                    addBorder(edge, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "paddingLeft":
                    edge2 = CSSShorthand.EDGE.LEFT;
                    addPadding(edge2, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "borderTopWidth":
                    edge = CSSShorthand.EDGE.TOP;
                    addBorder(edge, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "borderBottomWidth":
                    edge = CSSShorthand.EDGE.BOTTOM;
                    addBorder(edge, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "margin":
                    edge3 = CSSShorthand.EDGE.ALL;
                    addMargin(edge3, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "marginTop":
                    edge3 = CSSShorthand.EDGE.TOP;
                    addMargin(edge3, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "padding":
                    edge2 = CSSShorthand.EDGE.ALL;
                    addPadding(edge2, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "marginBottom":
                    edge3 = CSSShorthand.EDGE.BOTTOM;
                    addMargin(edge3, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "borderLeftWidth":
                    edge = CSSShorthand.EDGE.LEFT;
                    addBorder(edge, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "paddingTop":
                    edge2 = CSSShorthand.EDGE.TOP;
                    addPadding(edge2, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "paddingBottom":
                    edge2 = CSSShorthand.EDGE.BOTTOM;
                    addPadding(edge2, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "paddingRight":
                    edge2 = CSSShorthand.EDGE.RIGHT;
                    addPadding(edge2, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "borderWidth":
                    edge = CSSShorthand.EDGE.ALL;
                    addBorder(edge, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "marginRight":
                    edge3 = CSSShorthand.EDGE.RIGHT;
                    addMargin(edge3, WXUtils.fastGetFloat(map.get(key)));
                    break;
                case "marginLeft":
                    edge3 = CSSShorthand.EDGE.LEFT;
                    addMargin(edge3, WXUtils.fastGetFloat(map.get(key)));
                    break;
            }
        }
    }

    public final void addShorthand(float[] fArr, AbsCSSShorthand.TYPE type) {
        AbsCSSShorthand absCSSShorthand;
        if (fArr == null) {
            fArr = new float[]{0.0f, 0.0f, 0.0f, 0.0f};
        }
        if (fArr.length == 4) {
            int i = C22901.$SwitchMap$io$dcloud$feature$uniapp$dom$AbsCSSShorthand$TYPE[type.ordinal()];
            if (i == 1) {
                absCSSShorthand = this.mMargins;
                if (absCSSShorthand == null) {
                    this.mMargins = new CSSShorthand(fArr);
                    return;
                }
            } else if (i == 2) {
                absCSSShorthand = this.mPaddings;
                if (absCSSShorthand == null) {
                    this.mPaddings = new CSSShorthand(fArr);
                    return;
                }
            } else {
                if (i != 3) {
                    return;
                }
                absCSSShorthand = this.mBorders;
                if (absCSSShorthand == null) {
                    this.mBorders = new CSSShorthand(fArr);
                    return;
                }
            }
            absCSSShorthand.replace(fArr);
        }
    }

    public void addStyle(Map<String, Object> map) {
        addStyle(map, false);
    }

    public final void addStyle(Map<String, Object> map, boolean z) {
        if (map == null || map.isEmpty()) {
            return;
        }
        AbsStyle absStyle = this.mStyles;
        if (absStyle == null) {
            this.mStyles = new WXStyle(map);
        } else {
            absStyle.putAll(map, z);
        }
    }

    @Override // 
    /* JADX INFO: renamed from: clone */
    public abstract AbsComponentData<T> mo7830clone();

    public AbsAttr getAttrs() {
        if (this.mAttributes == null) {
            this.mAttributes = new WXAttr();
        }
        return this.mAttributes;
    }

    public AbsCSSShorthand getBorder() {
        if (this.mBorders == null) {
            this.mBorders = new CSSShorthand();
        }
        return this.mBorders;
    }

    public AbsEvent getEvents() {
        if (this.mEvents == null) {
            this.mEvents = new WXEvent();
        }
        return this.mEvents;
    }

    public AbsCSSShorthand getMargin() {
        if (this.mMargins == null) {
            this.mMargins = new CSSShorthand();
        }
        return this.mMargins;
    }

    public AbsCSSShorthand getPadding() {
        if (this.mPaddings == null) {
            this.mPaddings = new CSSShorthand();
        }
        return this.mPaddings;
    }

    public long getRenderObjectPr() {
        return this.renderObjectPr;
    }

    public AbsStyle getStyles() {
        if (this.mStyles == null) {
            this.mStyles = new WXStyle();
        }
        return this.mStyles;
    }

    public boolean isRenderPtrEmpty() {
        return this.renderObjectPr == 0;
    }

    public final void setBorders(CSSShorthand cSSShorthand) {
        this.mBorders = cSSShorthand;
    }

    public final void setMargins(CSSShorthand cSSShorthand) {
        this.mMargins = cSSShorthand;
    }

    public final void setPaddings(CSSShorthand cSSShorthand) {
        this.mPaddings = cSSShorthand;
    }

    public synchronized void setRenderObjectPr(long j) {
        long j2 = this.renderObjectPr;
        if (j2 != j) {
            if (j2 != 0) {
                throw new RuntimeException("RenderObjectPr has " + j + " old renderObjectPtr " + this.renderObjectPr);
            }
            this.renderObjectPr = j;
        }
    }
}
