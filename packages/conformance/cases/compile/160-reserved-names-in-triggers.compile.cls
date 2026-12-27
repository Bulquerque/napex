// A reserved word as a name in a trigger.
trigger Sb_TrgInner on Account (before insert) {
    Integer inner = 1;
}
// next class
trigger Sb_TrgObject on Account (before insert) {
    Integer object;
}
// next class
trigger Sb_TrgSelect on Account (before insert) {
    Integer select = 1;
}
// next class
trigger Sb_TrgBreak on Account (before insert) {
    Integer break;
}
// next class
trigger Sb_TrgEach on Account (before insert) {
    for (Integer outer : new List<Integer>()) {}
}
// next class
trigger Sb_TrgCatch on Account (before insert) {
    try {} catch (Exception inner) {}
}
// next class
trigger Sb_TrgPlain on Account (before insert) {
    Integer after = 1;
}
