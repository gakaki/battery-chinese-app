.class final Lcom/amap/api/col/3l/et$1;
.super Ljava/lang/Object;
.source "BottomDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/et;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/et;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/et;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/amap/api/col/3l/et$1;->a:Lcom/amap/api/col/3l/et;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 0

    .line 37
    iget-object p1, p0, Lcom/amap/api/col/3l/et$1;->a:Lcom/amap/api/col/3l/et;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/et;->dismiss()V

    return-void
.end method
