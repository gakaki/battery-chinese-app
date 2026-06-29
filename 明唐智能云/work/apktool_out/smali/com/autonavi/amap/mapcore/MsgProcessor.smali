.class public Lcom/autonavi/amap/mapcore/MsgProcessor;
.super Ljava/lang/Object;
.source "MsgProcessor.java"


# static fields
.field private static mDelegate:Lcom/amap/api/col/3l/hb;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Lcom/amap/api/col/3l/hb;

    invoke-direct {v0}, Lcom/amap/api/col/3l/hb;-><init>()V

    sput-object v0, Lcom/autonavi/amap/mapcore/MsgProcessor;->mDelegate:Lcom/amap/api/col/3l/hb;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeInit(Landroid/content/Context;)I
.end method

.method public static nativeInitInfo(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7

    .line 15
    sget-object v0, Lcom/autonavi/amap/mapcore/MsgProcessor;->mDelegate:Lcom/amap/api/col/3l/hb;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/amap/api/col/3l/hb;->a(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 16
    invoke-static {p0}, Lcom/autonavi/amap/mapcore/MsgProcessor;->nativeInit(Landroid/content/Context;)I

    return-void
.end method

.method public static nativeMsgProcessor(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 20
    sget-object v0, Lcom/autonavi/amap/mapcore/MsgProcessor;->mDelegate:Lcom/amap/api/col/3l/hb;

    invoke-virtual {v0, p0, p1}, Lcom/amap/api/col/3l/hb;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
