// An autolaunched flow reads variables whose default names another, after it assigns the one named
Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Live', new Map<String, Object>{ 'vIn' => 'given' });
f.start();
for (String name : new List<String>{ 'oCopyEarly', 'oMergeEarly', 'oCutEarly', 'vSrc', 'vCopy', 'vMerge', 'vKeep', 'vHop', 'vHalf', 'vCut', 'vIn', 'vInCopy', 'vCycleA', 'vCycleB' }) {
    System.debug(name + ' ' + f.getVariableValue(name));
}
