.class final LRebornLauncherDialog$Confirm;
.super Ljava/lang/Object;
.source "RebornLauncherDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LRebornLauncherDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Confirm"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final group:Landroid/widget/RadioGroup;

.field private final icon:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/widget/RadioGroup;Ljava/lang/String;)V
    .registers 5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LRebornLauncherDialog$Confirm;->context:Landroid/content/Context;

    iput-object p2, p0, LRebornLauncherDialog$Confirm;->prefs:Landroid/content/SharedPreferences;

    iput-object p3, p0, LRebornLauncherDialog$Confirm;->group:Landroid/widget/RadioGroup;

    iput-object p4, p0, LRebornLauncherDialog$Confirm;->icon:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 63
    iget-object p1, p0, LRebornLauncherDialog$Confirm;->group:Landroid/widget/RadioGroup;

    iget-object p2, p0, LRebornLauncherDialog$Confirm;->group:Landroid/widget/RadioGroup;

    invoke-virtual {p2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 64
    if-eqz p1, :cond_47

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Ljava/lang/String;

    if-nez p2, :cond_17

    goto :goto_47

    .line 65
    :cond_17
    iget-object p2, p0, LRebornLauncherDialog$Confirm;->prefs:Landroid/content/SharedPreferences;

    iget-object v0, p0, LRebornLauncherDialog$Confirm;->icon:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p2, v0, p1}, LRebornLauncherDialog;->apply(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_46

    .line 66
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ru"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 67
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    goto :goto_3c

    .line 68
    :cond_3a
    const-string p1, "Could not save appearance. Please try again."

    .line 69
    :goto_3c
    iget-object p2, p0, LRebornLauncherDialog$Confirm;->context:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 71
    :cond_46
    return-void

    .line 64
    :cond_47
    :goto_47
    return-void
.end method
