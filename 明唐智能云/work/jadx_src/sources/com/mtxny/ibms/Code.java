package com.mtxny.ibms;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import java.util.Random;

/* JADX INFO: loaded from: classes2.dex */
public class Code {
    private static final int BASE_PADDING_LEFT = 10;
    private static final int BASE_PADDING_TOP = 15;
    private static final char[] CHARS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'j', 'k', 'm', 'n', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'};
    private static final int DEFAULT_CODE_LENGTH = 4;
    private static final int DEFAULT_FONT_SIZE = 25;
    private static final int DEFAULT_HEIGHT = 40;
    private static final int DEFAULT_LINE_NUMBER = 5;
    private static final int DEFAULT_WIDTH = 100;
    private static final int RANGE_PADDING_LEFT = 15;
    private static final int RANGE_PADDING_TOP = 20;
    private static Code bmpCode;
    private String code;
    private int padding_left;
    private int padding_top;
    private int width = 100;
    private int height = 40;
    private int base_padding_left = 10;
    private int range_padding_left = 15;
    private int base_padding_top = 15;
    private int range_padding_top = 20;
    private int codeLength = 4;
    private int line_number = 5;
    private int font_size = 25;
    private Random random = new Random();

    public static Code getInstance() {
        if (bmpCode == null) {
            bmpCode = new Code();
        }
        return bmpCode;
    }

    public Bitmap createBitmap() {
        this.padding_left = 0;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(this.width, this.height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        this.code = createCode();
        canvas.drawColor(-1);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setTextSize(this.font_size);
        for (int i = 0; i < this.code.length(); i++) {
            randomTextStyle(paint);
            randomPadding();
            canvas.drawText(this.code.charAt(i) + "", this.padding_left, this.padding_top, paint);
        }
        for (int i2 = 0; i2 < this.line_number; i2++) {
            drawLine(canvas, paint);
        }
        canvas.save();
        canvas.restore();
        return bitmapCreateBitmap;
    }

    public String getCode() {
        return this.code;
    }

    private String createCode() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.codeLength; i++) {
            char[] cArr = CHARS;
            sb.append(cArr[this.random.nextInt(cArr.length)]);
        }
        return sb.toString();
    }

    private void drawLine(Canvas canvas, Paint paint) {
        int iRandomColor = randomColor();
        int iNextInt = this.random.nextInt(this.width);
        int iNextInt2 = this.random.nextInt(this.height);
        int iNextInt3 = this.random.nextInt(this.width);
        int iNextInt4 = this.random.nextInt(this.height);
        paint.setStrokeWidth(1.0f);
        paint.setColor(iRandomColor);
        canvas.drawLine(iNextInt, iNextInt2, iNextInt3, iNextInt4, paint);
    }

    private int randomColor() {
        return randomColor(1);
    }

    private int randomColor(int i) {
        return Color.rgb(this.random.nextInt(256) / i, this.random.nextInt(256) / i, this.random.nextInt(256) / i);
    }

    private void randomTextStyle(Paint paint) {
        paint.setColor(randomColor());
        paint.setFakeBoldText(this.random.nextBoolean());
        float fNextInt = this.random.nextInt(11) / 10;
        if (!this.random.nextBoolean()) {
            fNextInt = -fNextInt;
        }
        paint.setTextSkewX(fNextInt);
    }

    private void randomPadding() {
        this.padding_left += this.base_padding_left + this.random.nextInt(this.range_padding_left);
        this.padding_top = this.base_padding_top + this.random.nextInt(this.range_padding_top);
    }
}
