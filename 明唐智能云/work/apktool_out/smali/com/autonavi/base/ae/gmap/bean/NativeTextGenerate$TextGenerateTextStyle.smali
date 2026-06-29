.class Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;
.super Ljava/lang/Object;
.source "NativeTextGenerate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TextGenerateTextStyle"
.end annotation


# instance fields
.field layoutDirection:I

.field singleLineCharaterLimit:I

.field textAlignment:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    .line 247
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->singleLineCharaterLimit:I

    const/4 v0, 0x0

    .line 248
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->textAlignment:I

    .line 249
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->layoutDirection:I

    return-void
.end method
