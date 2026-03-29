script:Destroy()
script = nil
shared.__thread = task.spawn(function()
    local v0 = os.clock()
    while task.wait() do
    end
    return
end)
Instance.new("BoxHandleAdornment", game:GetService("ReplicatedFirst"))
Instance.new("ConeHandleAdornment", game:GetService("ReplicatedFirst"))
return
