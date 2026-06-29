package io.dcloud.feature.weex_amap.adapter.marker;

import android.content.Context;
import android.text.TextUtils;
import android.widget.TextView;
import com.alibaba.fastjson.JSONObject;
import com.facebook.common.util.UriUtil;
import com.taobao.weex.common.Constants;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.uniapp.utils.UniViewUtils;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.p056ui.ArrowTextView;

/* JADX INFO: loaded from: classes2.dex */
public class AbsMarkerTextView {
    private String borderColor;
    private String content;
    private String display;
    private float mViewPort;
    private String color = "#000";
    private float fontSize = 11.0f;
    private int borderRadius = 0;
    private int borderWidth = 0;
    private String bgColor = "#fff";
    private int padding = 0;
    private int textAlign = 3;

    public void destroy() {
    }

    public AbsMarkerTextView(JSONObject c, float viewPort) {
        this.mViewPort = viewPort;
        setContent(c);
        setColor(c);
        setFontSize(c);
        setBorderRadius(c);
        setBorderWidth(c);
        setBorderColor(c);
        setBgColor(c);
        setPadding(c);
        setDisplay(c);
        setTextAlign(c);
    }

    public void setContent(JSONObject c) {
        if (c.containsKey(UriUtil.LOCAL_CONTENT_SCHEME)) {
            this.content = c.getString(UriUtil.LOCAL_CONTENT_SCHEME);
        }
    }

    public void setColor(JSONObject c) {
        if (c.containsKey("color")) {
            this.color = c.getString("color");
        }
    }

    public void setFontSize(JSONObject c) {
        if (c.containsKey(Constants.Name.FONT_SIZE)) {
            this.fontSize = UniUtils.getFloat(c.get(Constants.Name.FONT_SIZE), Float.valueOf(10.0f)).floatValue();
        }
    }

    public void setBorderRadius(JSONObject c) {
        if (c.containsKey(Constants.Name.BORDER_RADIUS)) {
            this.borderRadius = (int) WXViewUtils.getRealSubPxByWidth(UniUtils.getInt(c.get(Constants.Name.BORDER_RADIUS)), this.mViewPort);
        }
    }

    public void setBorderWidth(JSONObject c) {
        if (c.containsKey(Constants.Name.BORDER_WIDTH)) {
            int i = UniUtils.getInt(c.get(Constants.Name.BORDER_WIDTH));
            this.borderWidth = i;
            this.padding = (int) UniViewUtils.getRealSubPxByWidth(i, this.mViewPort);
        }
    }

    public void setBorderColor(JSONObject c) {
        if (c.containsKey(Constants.Name.BORDER_COLOR)) {
            this.borderColor = c.getString(Constants.Name.BORDER_COLOR);
        }
    }

    public void setBgColor(JSONObject c) {
        if (c.containsKey("bgColor")) {
            this.bgColor = c.getString("bgColor");
        }
    }

    public void setPadding(JSONObject c) {
        if (c.containsKey("padding")) {
            int intValue = c.getIntValue("padding");
            this.padding = intValue;
            this.padding = (int) UniViewUtils.getRealSubPxByWidth(intValue, this.mViewPort);
        }
    }

    public void setDisplay(JSONObject c) {
        if (c.containsKey("display")) {
            this.display = c.getString("display");
        }
    }

    public boolean isAlwaysDisPlay() {
        return !TextUtils.isEmpty(this.display) && this.display.equals("ALWAYS");
    }

    public void setTextAlign(JSONObject c) {
        if (c.containsKey(Constants.Name.TEXT_ALIGN)) {
            this.textAlign = 3;
            String string = c.getString(Constants.Name.TEXT_ALIGN);
            string.hashCode();
            if (string.equals("center")) {
                this.textAlign = 17;
            } else if (string.equals("right")) {
                this.textAlign = 5;
            }
        }
    }

    public void update(JSONObject c) {
        setContent(c);
        setColor(c);
        setFontSize(c);
        setBorderRadius(c);
        setBorderWidth(c);
        setBorderColor(c);
        setBgColor(c);
        setPadding(c);
        setDisplay(c);
        setTextAlign(c);
    }

    public TextView getTextView(Context context, boolean isSharp) {
        ArrowTextView arrowTextView = new ArrowTextView(context, isSharp);
        arrowTextView.setBgColor(MapResourceUtils.getColor(this.bgColor));
        arrowTextView.setTextPadding(this.padding);
        arrowTextView.setGravity(this.textAlign);
        arrowTextView.setRadius(this.borderRadius);
        arrowTextView.setStrokeWidth(this.borderWidth);
        if (!TextUtils.isEmpty(this.borderColor)) {
            arrowTextView.setStrokeColor(MapResourceUtils.getColor(this.borderColor));
        }
        arrowTextView.setText(this.content);
        arrowTextView.setIncludeFontPadding(false);
        if (!TextUtils.isEmpty(this.color)) {
            arrowTextView.setTextColor(MapResourceUtils.getColor(this.color));
        }
        float f = this.fontSize;
        if (f > 0.0f) {
            arrowTextView.setTextSize(0, UniViewUtils.getRealPxByWidth(f, this.mViewPort));
        }
        return arrowTextView;
    }
}
