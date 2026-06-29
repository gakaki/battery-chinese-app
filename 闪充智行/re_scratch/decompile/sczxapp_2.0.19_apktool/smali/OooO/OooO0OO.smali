.class public final LOooO/OooO0OO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/view/ScanActionMenuView;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, LOooO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    .line 1
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0oo:LOooO/OooO0Oo;

    if-eqz p1, :cond_0

    .line 2
    check-cast p1, LOooO0oO/OooO0O0;

    .line 3
    iget-object p1, p1, LOooO0oO/OooO0O0;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 4
    invoke-virtual {p1}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0()V

    :cond_0
    return-void
.end method
