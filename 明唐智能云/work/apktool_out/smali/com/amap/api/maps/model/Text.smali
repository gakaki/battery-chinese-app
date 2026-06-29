.class public final Lcom/amap/api/maps/model/Text;
.super Ljava/lang/Object;
.source "Text.java"


# static fields
.field public static final ALIGN_BOTTOM:I = 0x10

.field public static final ALIGN_CENTER_HORIZONTAL:I = 0x4

.field public static final ALIGN_CENTER_VERTICAL:I = 0x20

.field public static final ALIGN_LEFT:I = 0x1

.field public static final ALIGN_RIGHT:I = 0x2

.field public static final ALIGN_TOP:I = 0x8


# instance fields
.field private marker:Lcom/amap/api/maps/model/Marker;

.field private textOptions:Lcom/amap/api/maps/model/TextOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/TextOptions;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    .line 60
    iput-object p2, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    return-void
.end method

.method private a()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    iget-object v1, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-static {v1}, Lcom/amap/api/col/3l/co;->b(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 1

    .line 85
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 375
    instance-of v0, p1, Lcom/amap/api/maps/model/Text;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 378
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    check-cast p1, Lcom/amap/api/maps/model/Text;

    iget-object p1, p1, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    .line 379
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 382
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method

.method public final getAlignX()I
    .locals 1

    .line 315
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getAlignX()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 317
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getAlignY()I
    .locals 1

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getAlignY()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 332
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getBackgroundColor()I
    .locals 1

    .line 194
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getBackgroundColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 196
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getFontColor()I
    .locals 1

    .line 223
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getFontColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 225
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getFontSize()I
    .locals 1

    .line 252
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getFontSize()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 254
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 101
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getObject()Ljava/lang/Object;
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 128
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 130
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getRotate()F
    .locals 1

    .line 436
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getRotateAngle()F

    move-result v0

    return v0
.end method

.method public final getText()Ljava/lang/String;
    .locals 1

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 167
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 282
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 456
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getZIndex()F

    move-result v0

    return v0
.end method

.method public final hashCode()I
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->hashCode()I

    move-result v0

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 360
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 362
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final remove()V
    .locals 1

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 73
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setAlign(II)V
    .locals 2

    .line 296
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/TextOptions;->align(II)Lcom/amap/api/maps/model/TextOptions;

    .line 297
    iget-object p1, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    iget-object p2, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    .line 298
    invoke-virtual {p2}, Lcom/amap/api/maps/model/TextOptions;->getAlignX()I

    move-result p2

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/amap/api/col/3l/co;->a(IZ)F

    move-result p2

    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    .line 299
    invoke-virtual {v0}, Lcom/amap/api/maps/model/TextOptions;->getAlignY()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/co;->a(IZ)F

    move-result v0

    .line 297
    invoke-virtual {p1, p2, v0}, Lcom/amap/api/maps/model/Marker;->setAnchor(FF)V

    .line 301
    invoke-direct {p0}, Lcom/amap/api/maps/model/Text;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 303
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setBackgroundColor(I)V
    .locals 1

    .line 180
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TextOptions;->backgroundColor(I)Lcom/amap/api/maps/model/TextOptions;

    .line 181
    invoke-direct {p0}, Lcom/amap/api/maps/model/Text;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 183
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setFontColor(I)V
    .locals 1

    .line 209
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TextOptions;->fontColor(I)Lcom/amap/api/maps/model/TextOptions;

    .line 210
    invoke-direct {p0}, Lcom/amap/api/maps/model/Text;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 212
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setFontSize(I)V
    .locals 1

    .line 238
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TextOptions;->fontSize(I)Lcom/amap/api/maps/model/TextOptions;

    .line 239
    invoke-direct {p0}, Lcom/amap/api/maps/model/Text;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 241
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setObject(Ljava/lang/Object;)V
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    return-void
.end method

.method public final setPosition(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 116
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setRotate(F)V
    .locals 1

    .line 423
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 425
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .locals 1

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TextOptions;->text(Ljava/lang/String;)Lcom/amap/api/maps/model/TextOptions;

    .line 144
    invoke-direct {p0}, Lcom/amap/api/maps/model/Text;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 267
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->textOptions:Lcom/amap/api/maps/model/TextOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TextOptions;->typeface(Landroid/graphics/Typeface;)Lcom/amap/api/maps/model/TextOptions;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 269
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 346
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 446
    iget-object v0, p0, Lcom/amap/api/maps/model/Text;->marker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    return-void
.end method
