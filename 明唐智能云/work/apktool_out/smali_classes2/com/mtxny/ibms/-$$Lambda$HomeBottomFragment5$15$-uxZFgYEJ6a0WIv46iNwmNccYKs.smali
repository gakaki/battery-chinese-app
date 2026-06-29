.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/HomeBottomFragment5$15;

.field private final synthetic f$1:Landroid/app/Dialog;

.field private final synthetic f$2:Lcom/mtxny/ibms/bean/VersionBean;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment5$15;Landroid/app/Dialog;Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$0:Lcom/mtxny/ibms/HomeBottomFragment5$15;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$2:Lcom/mtxny/ibms/bean/VersionBean;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$0:Lcom/mtxny/ibms/HomeBottomFragment5$15;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;->f$2:Lcom/mtxny/ibms/bean/VersionBean;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mtxny/ibms/HomeBottomFragment5$15;->lambda$onResponse$0$HomeBottomFragment5$15(Landroid/app/Dialog;Lcom/mtxny/ibms/bean/VersionBean;Landroid/view/View;)V

    return-void
.end method
