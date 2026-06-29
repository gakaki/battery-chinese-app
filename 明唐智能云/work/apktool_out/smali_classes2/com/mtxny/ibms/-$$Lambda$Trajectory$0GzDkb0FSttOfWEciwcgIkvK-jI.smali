.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Trajectory;

.field private final synthetic f$1:Landroid/widget/ListPopupWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Trajectory;Landroid/widget/ListPopupWindow;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;->f$0:Lcom/mtxny/ibms/Trajectory;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;->f$1:Landroid/widget/ListPopupWindow;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;->f$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;->f$1:Landroid/widget/ListPopupWindow;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/mtxny/ibms/Trajectory;->lambda$choose1$4$Trajectory(Landroid/widget/ListPopupWindow;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
