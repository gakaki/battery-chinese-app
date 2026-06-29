.class final Lcom/amap/api/col/3l/x$a;
.super Ljava/lang/Object;
.source "FeatureManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/x;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static a:Lcom/amap/api/col/3l/x;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Lcom/amap/api/col/3l/x;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/x;-><init>(B)V

    sput-object v0, Lcom/amap/api/col/3l/x$a;->a:Lcom/amap/api/col/3l/x;

    return-void
.end method

.method static synthetic a()Lcom/amap/api/col/3l/x;
    .locals 1

    .line 49
    sget-object v0, Lcom/amap/api/col/3l/x$a;->a:Lcom/amap/api/col/3l/x;

    return-object v0
.end method
