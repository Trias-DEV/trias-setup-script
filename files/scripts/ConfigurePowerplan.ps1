$NewPlanGUID = (powercfg -duplicatescheme 381b4222-f694-41f0-9685-ff5bb260df2e).Split(' ')[-3]
powercfg -changename $NewPlanGUID "TriasHighPerformance" "Custom high performance plan"
powercfg -setactive $NewPlanGUID

powercfg -x -disk-timeout-ac 0
powercfg -x -standby-timeout-ac 0
powercfg -x -monitor-timeout-ac 0
powercfg /hibernate off