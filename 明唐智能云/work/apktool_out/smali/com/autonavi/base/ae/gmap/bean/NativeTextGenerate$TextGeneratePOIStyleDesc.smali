.class Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;
.super Ljava/lang/Object;
.source "NativeTextGenerate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TextGeneratePOIStyleDesc"
.end annotation


# instance fields
.field boldFont:I

.field fontBgColor:I

.field fontBorderColor:I

.field fontColor:I

.field fontSize:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 254
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontSize:I

    .line 255
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontColor:I

    .line 256
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontBorderColor:I

    .line 257
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontBgColor:I

    .line 258
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->boldFont:I

    return-void
.end method
