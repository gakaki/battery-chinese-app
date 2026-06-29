.class public Lcom/amap/api/maps/model/BaseOverlay;
.super Ljava/lang/Object;
.source "BaseOverlay.java"


# instance fields
.field protected Field1:Ljava/lang/Object;

.field protected Field2:Ljava/lang/Object;

.field protected overlayName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 9
    iput-object v0, p0, Lcom/amap/api/maps/model/BaseOverlay;->overlayName:Ljava/lang/String;

    .line 15
    iput-object p1, p0, Lcom/amap/api/maps/model/BaseOverlay;->overlayName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs method1([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected varargs method2([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method
