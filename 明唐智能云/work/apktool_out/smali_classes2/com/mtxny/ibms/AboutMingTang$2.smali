.class Lcom/mtxny/ibms/AboutMingTang$2;
.super Ljava/lang/Object;
.source "AboutMingTang.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/AboutMingTang;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/AboutMingTang;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/AboutMingTang;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mtxny/ibms/AboutMingTang$2;->this$0:Lcom/mtxny/ibms/AboutMingTang;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 30
    iget-object p1, p0, Lcom/mtxny/ibms/AboutMingTang$2;->this$0:Lcom/mtxny/ibms/AboutMingTang;

    invoke-virtual {p1}, Lcom/mtxny/ibms/AboutMingTang;->finish()V

    return-void
.end method
