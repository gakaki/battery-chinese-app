.class final Lcom/amap/api/col/3l/dj$c;
.super Ljava/lang/Object;
.source "GlesUtility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/dj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field public a:[I

.field public b:[I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/amap/api/col/3l/dj$c;->a:[I

    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 89
    iput-object v0, p0, Lcom/amap/api/col/3l/dj$c;->b:[I

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/amap/api/col/3l/dj$c;-><init>()V

    return-void
.end method
