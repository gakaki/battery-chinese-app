.class public final Lcom/amap/api/maps/model/TextOptions;
.super Ljava/lang/Object;
.source "TextOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/TextOptionsCreator;


# instance fields
.field a:Ljava/lang/String;

.field private alignX:I

.field private alignY:I

.field private backgroundColor:I

.field private fontColor:I

.field private fontSize:I

.field private isVisible:Z

.field private object:Ljava/lang/Object;

.field private position:Lcom/amap/api/maps/model/LatLng;

.field private rotate:F

.field private text:Ljava/lang/String;

.field private typeface:Landroid/graphics/Typeface;

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lcom/amap/api/maps/model/TextOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/TextOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/TextOptions;->CREATOR:Lcom/amap/api/maps/model/TextOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    const/4 v0, 0x4

    .line 23
    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    const/16 v0, 0x20

    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    const/4 v0, -0x1

    .line 25
    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    const/high16 v0, -0x1000000

    .line 26
    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    const/16 v0, 0x14

    .line 28
    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    return-void
.end method


# virtual methods
.method public final align(II)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 183
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    .line 184
    iput p2, p0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    return-object p0
.end method

.method public final backgroundColor(I)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 196
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    return-object p0
.end method

.method public final clone()Lcom/amap/api/maps/model/TextOptions;
    .locals 2

    .line 69
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 71
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 73
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/TextOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/TextOptions;-><init>()V

    .line 74
    iget-object v1, p0, Lcom/amap/api/maps/model/TextOptions;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/TextOptions;->a:Ljava/lang/String;

    .line 75
    iget-object v1, p0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    .line 76
    iget-object v1, p0, Lcom/amap/api/maps/model/TextOptions;->text:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/TextOptions;->text:Ljava/lang/String;

    .line 77
    iget-object v1, p0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    iput-object v1, v0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    .line 78
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->rotate:F

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->rotate:F

    .line 79
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    .line 80
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    .line 81
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    .line 82
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    .line 83
    iget-object v1, p0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    iput-object v1, v0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    .line 84
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    .line 85
    iget v1, p0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    .line 86
    iget-boolean v1, p0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->clone()Lcom/amap/api/maps/model/TextOptions;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final fontColor(I)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 220
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    return-object p0
.end method

.method public final fontSize(I)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 232
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    return-object p0
.end method

.method public final getAlignX()I
    .locals 1

    .line 283
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    return v0
.end method

.method public final getAlignY()I
    .locals 1

    .line 293
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    return v0
.end method

.method public final getBackgroundColor()I
    .locals 1

    .line 303
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    return v0
.end method

.method public final getFontColor()I
    .locals 1

    .line 313
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    return v0
.end method

.method public final getFontSize()I
    .locals 1

    .line 333
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    return v0
.end method

.method public final getObject()Ljava/lang/Object;
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    return-object v0
.end method

.method public final getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getRotate()F
    .locals 1

    .line 273
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->rotate:F

    return v0
.end method

.method public final getText()Ljava/lang/String;
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->text:Ljava/lang/String;

    return-object v0
.end method

.method public final getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 343
    iget v0, p0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 353
    iget-boolean v0, p0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    return v0
.end method

.method public final position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    return-object p0
.end method

.method public final rotate(F)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 170
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->rotate:F

    return-object p0
.end method

.method public final setObject(Ljava/lang/Object;)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    return-object p0
.end method

.method public final text(Ljava/lang/String;)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/amap/api/maps/model/TextOptions;->text:Ljava/lang/String;

    return-object p0
.end method

.method public final typeface(Landroid/graphics/Typeface;)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    if-eqz p1, :cond_0

    .line 133
    iput-object p1, p0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    :cond_0
    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 146
    iput-boolean p1, p0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 39
    iget-object p2, p0, Lcom/amap/api/maps/model/TextOptions;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 41
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_0

    .line 42
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    const-string v2, "lat"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 43
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->position:Lcom/amap/api/maps/model/LatLng;

    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const-string v2, "lng"

    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 45
    :cond_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 46
    iget-object p2, p0, Lcom/amap/api/maps/model/TextOptions;->text:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    iget-object p2, p0, Lcom/amap/api/maps/model/TextOptions;->typeface:Landroid/graphics/Typeface;

    invoke-virtual {p2}, Landroid/graphics/Typeface;->getStyle()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->rotate:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 49
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->alignX:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->alignY:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->backgroundColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->fontColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->fontSize:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget p2, p0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 55
    iget-boolean p2, p0, Lcom/amap/api/maps/model/TextOptions;->isVisible:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 56
    iget-object p2, p0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    instance-of p2, p2, Landroid/os/Parcelable;

    if-eqz p2, :cond_1

    .line 57
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 58
    iget-object v0, p0, Lcom/amap/api/maps/model/TextOptions;->object:Ljava/lang/Object;

    check-cast v0, Landroid/os/Parcelable;

    const-string v1, "obj"

    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 59
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/TextOptions;
    .locals 0

    .line 158
    iput p1, p0, Lcom/amap/api/maps/model/TextOptions;->zIndex:F

    return-object p0
.end method
