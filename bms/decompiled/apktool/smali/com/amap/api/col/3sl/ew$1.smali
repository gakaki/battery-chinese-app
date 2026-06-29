.class final Lcom/amap/api/col/3sl/ew$1;
.super Ljava/lang/Object;
.source "BottomDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ew;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ew;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ew;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ew$1;->a:Lcom/amap/api/col/3sl/ew;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/ew$1;->a:Lcom/amap/api/col/3sl/ew;

    .line 37
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ew;->dismiss()V

    return-void
.end method
