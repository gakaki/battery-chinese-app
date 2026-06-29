.class public Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;
.super Ljava/lang/Object;
.source "MultiPointItemHitTest.java"


# instance fields
.field public index:I

.field public overlayName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->index:I

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->overlayName:Ljava/lang/String;

    return-void
.end method
