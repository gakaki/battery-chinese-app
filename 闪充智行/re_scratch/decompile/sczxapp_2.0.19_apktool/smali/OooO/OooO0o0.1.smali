.class public final LOooO/OooO0o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/view/ScanResultPointView;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/view/ScanResultPointView;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO/OooO0o0;->OooO00o:Lcom/xtao/barcodescan/view/ScanResultPointView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, LOooO/OooO0o0;->OooO00o:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 1
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0OO:LOooO/OooO0oo;

    if-eqz p1, :cond_0

    .line 2
    check-cast p1, LOooO0oO/OooO0OO;

    invoke-virtual {p1}, LOooO0oO/OooO0OO;->OooO00o()V

    :cond_0
    iget-object p1, p0, LOooO/OooO0o0;->OooO00o:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 3
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    .line 4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    return-void
.end method
