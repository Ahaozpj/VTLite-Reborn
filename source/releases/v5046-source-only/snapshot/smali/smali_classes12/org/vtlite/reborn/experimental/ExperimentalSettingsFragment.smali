.class public final Lorg/vtlite/reborn/experimental/ExperimentalSettingsFragment;
.super Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;-><init>()V

    return-void
.end method

.method private refresh()V
    .registers 3

    invoke-virtual {p0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroidx/preference/PreferenceScreen;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes;->settings(Landroidx/preference/PreferenceScreen;Landroid/content/Context;)V

    invoke-static {v0}, Lorg/vtlite/reborn/r009/VoiceControls;->install(Landroidx/preference/PreferenceScreen;)V

    invoke-static {v0}, Lorg/vtlite/reborn/r011/CaptureControls;->install(Landroidx/preference/PreferenceScreen;)V

    :cond_13
    return-void
.end method


# virtual methods
.method protected S4()Ljava/lang/String;
    .registers 2

    const-string v0, "\u0422\u0435\u0441\u0442\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u0438 Reborn"

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f150003

    invoke-virtual {p0, v0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->addPreferencesFromResource(I)V

    invoke-direct {p0}, Lorg/vtlite/reborn/experimental/ExperimentalSettingsFragment;->refresh()V

    return-void
.end method

.method public onResume()V
    .registers 1

    invoke-super {p0}, Lcom/vtosters/lite/general/fragments/MaterialPreferenceToolbarFragment;->onResume()V

    invoke-direct {p0}, Lorg/vtlite/reborn/experimental/ExperimentalSettingsFragment;->refresh()V

    return-void
.end method
