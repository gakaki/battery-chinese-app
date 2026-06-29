.class public final Lcom/amap/api/col/3l/fk$g;
.super Ljava/lang/Object;
.source "AuthConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/fk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public a:J

.field public b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Long;Ljava/lang/String;)V
    .locals 2

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 93
    iput-wide v0, p0, Lcom/amap/api/col/3l/fk$g;->a:J

    const-string v0, ""

    .line 94
    iput-object v0, p0, Lcom/amap/api/col/3l/fk$g;->b:Ljava/lang/String;

    .line 96
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/fk$g;->a:J

    .line 97
    iput-object p2, p0, Lcom/amap/api/col/3l/fk$g;->b:Ljava/lang/String;

    return-void
.end method
