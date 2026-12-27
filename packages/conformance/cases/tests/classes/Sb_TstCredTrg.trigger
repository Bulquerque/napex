trigger Sb_TstCredTrg on Account(before insert) {
    if (Trigger.new[0].Name == 'Sb_TstCredTrg') {
        Sb_TstCredCall.fromTrigger = Sb_TstCredCall.get();
    }
}
