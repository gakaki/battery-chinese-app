.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Trajectory;

.field private final synthetic f$1:Ljava/util/List;

.field private final synthetic f$2:Landroid/widget/ListPopupWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Trajectory;Ljava/util/List;Landroid/widget/ListPopupWindow;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$0:Lcom/mtxny/ibms/Trajectory;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$2:Landroid/widget/ListPopupWindow;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;->f$2:Landroid/widget/ListPopupWindow;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/mtxny/ibms/Trajectory;->lambda$choose2$13$Trajectory(Ljava/util/List;Landroid/widget/ListPopupWindow;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
