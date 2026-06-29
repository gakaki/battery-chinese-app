.class public final LOooO0oO/OooO0OO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LOooO/OooO0oo;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final OooO00o()V
    .locals 2

    iget-object v0, p0, LOooO0oO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 1
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    const/4 v1, 0x1

    .line 2
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 3
    iput-boolean v1, v0, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 4
    iget-object v0, p0, LOooO0oO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 5
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 6
    iget-object v0, v0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    .line 7
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 8
    iget-object v0, p0, LOooO0oO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 9
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    const/16 v1, 0x8

    .line 10
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
