.class public final Lcom/amap/api/col/3sl/ly;
.super Lcom/amap/api/col/3sl/ma;
.source "SwitchUpdateStrategy.java"


# instance fields
.field private a:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ma;-><init>()V

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ly;->a:Z

    return-void
.end method


# virtual methods
.method protected final c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ly;->a:Z

    return v0
.end method
