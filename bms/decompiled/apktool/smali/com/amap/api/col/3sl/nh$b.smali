.class public final Lcom/amap/api/col/3sl/nh$b;
.super Ljava/lang/Object;
.source "RssiManager.java"

# interfaces
.implements Lcom/amap/api/col/3sl/nf;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/nh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:J

.field private b:I


# direct methods
.method constructor <init>(JI)V
    .locals 0

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/amap/api/col/3sl/nh$b;->a:J

    iput p3, p0, Lcom/amap/api/col/3sl/nh$b;->b:I

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/col/3sl/nh$b;->a:J

    return-wide v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/nh$b;->b:I

    return v0
.end method
